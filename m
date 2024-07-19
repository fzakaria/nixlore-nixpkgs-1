From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Fri, 19 Jul 2024 16:06:40 +0000
Message-ID: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The goal is to provide one official function, that is tested, that supports the majority of use cases. Those use cases are `replace-secret`, `genJqSecretsReplacementSnippet` and any module using a `_secret` field.

Currently, these use cases all have different implementations. They all work of course, but having a central function that is tested and works for all cases would be better for maintainability and re-usability. Indeed, other modules that currently do not support secrets will be easily able to.

This function has one additional feature compared to existing ones, it is generic in the config generator function, allowing one to generate a JSON, YAML, INI or whatever configuration file.

### Concrete example

The following service definition:
```nix
systemd.services.outOfBand = {
  wantedBy = [ "sysinit.target" ];
  after = [ "sysinit.target" ];
  unitConfig.DefaultDependencies = false;
  serviceConfig.Type = "oneshot";
  serviceConfig.RemainAfterExit = true; # Allows wait_for_unit to work.
  serviceConfig.StateDirectory = "outOfBandConfig";

  outOfBandConfig = [{
    name = "myconfig.json";
    config = {
      a.a._secret = "/run/secrets/a-secret.txt";
      b._secret = "/run/secrets/b-secret.txt";
      b.prefix = "prefix-";
      b.suffix = "-suffix";
      c = "not secret C";
      d.d = "not secret D";
      e._secret = "/run/secrets/e-secret.txt";
      e.prefixIfNotPresent = "prefix-";
      e.suffixIfNotPresent = "-suffix";
    };
    generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON { });
  }];
  serviceConfig.DynamicUser = true;
  script = ''
    echo $STATE_DIRECTORY/myconfig.json
    cat $STATE_DIRECTORY/myconfig.json
  '';
};
```
With the content of the secret files being:
```nix
aSecret -> "Secret of A";
bSecret -> "Secret of B";
eSecret -> "prefix-abc";
```
Produces the service:
```
[Unit]
After=sysinit.target
DefaultDependencies=false
[Service]
DynamicUser=true
ExecStart=/nix/store/2l8qay4wfjd3f35lk5npz2jrx0r3wgl5-unit-script-outOfBand-start/bin/outOfBand-start
ExecStartPre=/nix/store/myfrvbz29xa0vz1q785ivp23k6z6r4ir-unit-script-outOfBand-outOfBandConfig/bin/outOfBand-outOfBandConfig
LoadCredential=a_a:/run/secrets/a-secret.txt
LoadCredential=b:/run/secrets/b-secret.txt
LoadCredential=e:/run/secrets/e-secret.txt
RemainAfterExit=true
StateDirectory=outOfBandConfig
Type=oneshot
[Install]
WantedBy=sysinit.target;
```
(I removed the `Environment=` to avoid cluttering the output)

And `cat /nix/store/myfrvbz29xa0vz1q785ivp23k6z6r4ir-unit-script-outOfBand-outOfBandConfig/bin/outOfBand-outOfBandConfig` is:
```
#!/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/bash
set -e
set -euo pipefail

test -d "$(dirname "$STATE_DIRECTORY/myconfig.json")" || mkdir -p "$(dirname "$STATE_DIRECTORY/myconfig.json")"
rm -f "$STATE_DIRECTORY/myconfig.json"
install -Dm600 "/nix/store/14445vijz8cbcja8lmdsm7w208amfll3-generator-template" "$STATE_DIRECTORY/myconfig.json"
/nix/store/sprys974vsv08pi82wa5sr93s7xpfzc8-replace-secret/bin/replace-secret \
  %SECRET_A_A% "$CREDENTIALS_DIRECTORY/a_a" "$STATE_DIRECTORY/myconfig.json" \
  --prefix="" \
  --suffix="" \
  --prefix-if-not-present="" \
  --suffix-if-not-present=""

/nix/store/sprys974vsv08pi82wa5sr93s7xpfzc8-replace-secret/bin/replace-secret \
  %SECRET_B% "$CREDENTIALS_DIRECTORY/b" "$STATE_DIRECTORY/myconfig.json" \
  --prefix="prefix-" \
  --suffix="-suffix" \
  --prefix-if-not-present="" \
  --suffix-if-not-present=""

/nix/store/sprys974vsv08pi82wa5sr93s7xpfzc8-replace-secret/bin/replace-secret \
  %SECRET_E% "$CREDENTIALS_DIRECTORY/e" "$STATE_DIRECTORY/myconfig.json" \
  --prefix="" \
  --suffix="" \
  --prefix-if-not-present="prefix-" \
  --suffix-if-not-present="-suffix"
```
With `cat /nix/store/14445vijz8cbcja8lmdsm7w208amfll3-generator-template` being:
```json
{"a":{"a":"%SECRET_A_A%"},"b":"%SECRET_B%","c":"not secret C","d":{"d":"not secret D"},"e":"%SECRET_E%"}
```
The final configuration file is:
```bash
$ ls -l /var/lib/outOfBandConfig/myconfig.json
-rw------- 1 outOfBand outOfBand 125 Jul 30 20:40 /var/lib/outOfBandConfig/myconfig.json

$ cat /var/lib/outOfBandConfig/myconfig.json
{"a":{"a":"Secret of A"},"b":"prefix-Secret of B-suffix","c":"not secret C","d":{"d":"not secret D"},"e":"prefix-abc-suffix"}
```
### Update existing code

I did a grep for `replace-secret`, `genJqSecretsReplacementSnippet` and `_secret` and compiled a list of modules that should/could be updated to use this instead. I already made some replacements - only for modules including tests - to prove that this implementation works in those cases. Hereunder is the compiled list of modules I found:

Modules using secrets
| module                                                                  | test-file                                            | replace-secret | genJqSecretsReplacementSnippet | _secret | updated |
|-------------------------------------------------------------------------|------------------------------------------------------|----------------|--------------------------------|---------|---------|
| ./nixos/modules/services/audio/mpd.nix                                  | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/audio/mpdscribble.nix                          | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/continuous-integration/jenkins/job-builder.nix | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/games/archisteamfarm.nix                       | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/logging/filebeat.nix                           | ./nixos/tests/elk.nix                                |                | ✓                               | ✓        | ✓       |
| ./nixos/modules/services/mail/mailman.nix                               | ./nixos/tests/mailman.nix                            | ✓               |                                |         |         |
| ./nixos/modules/services/matrix/mjolnir.nix                             | ./nixos/tests/matrix/mjolnir.nix                     | ✓               |                                |         |         |
| ./nixos/modules/services/misc/forgejo.nix                               | ./nixos/tests/forgejo.nix ./nixos/tests/renovate.nix | ✓               |                                |         |         |
| ./nixos/modules/services/misc/geoipupdate.nix                           | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/misc/gitea.nix                                 | ./nixos/tests/gitea.nix                              | ✓               |                                |         |         |
| ./nixos/modules/services/misc/gitlab.nix                                | ./nixos/tests/gitlab.nix                             | ✓               |                                | ✓        | ✓       |
| ./nixos/modules/services/monitoring/parsedmarc.nix                      | ./nixos/tests/parsedmarc/default.nix                 | ✓               |                                | ✓        |         |
| ./nixos/modules/services/monitoring/ups.nix                             | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/networking/coturn.nix                          | ./nixos/tests/coturn.nix                             | ✓               |                                |         |         |
| ./nixos/modules/services/networking/ddclient.nix                        | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/networking/gns3-server.nix                     | ./nixos/tests/gns3-server.nix                        | ✓               |                                |         |         |
| ./nixos/modules/services/networking/netbird/coturn.nix                  | ./nixos/tests/coturn.nix                             | ✓               |                                |         |         |
| ./nixos/modules/services/networking/netbird/management.nix              | ./nixos/tests/netbird.nix                            |                | ✓                               | ✓        |         |
| ./nixos/modules/services/networking/sing-box.nix                        | ./nixos/tests/sing-box.nix                           |                | ✓                               | ✓        |         |
| ./nixos/modules/services/web-apps/akkoma.nix                            | ./nixos/tests/akkoma.nix                             | ✓               |                                |         | ✓        |
| ./nixos/modules/services/web-apps/artalk.nix                            | ./nixos/tests/artalk.nix                             |                | ✓                               | ✓        |         |
| ./nixos/modules/services/web-apps/atlassian/confluence.nix              | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/web-apps/atlassian/crowd.nix                   | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/web-apps/atlassian/jira.nix                    | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/web-apps/bookstack.nix                         | ∄                                                    |                |                                |         |         |
| ./nixos/modules/services/web-apps/davis.nix                             | ./nixos/tests/davis.nix                              | ✓               |                                | ✓        |         |
| ./nixos/modules/services/web-apps/dex.nix                               | ./nixos/tests/dex-oidc.nix                           | ✓               |                                |         |         |
| ./nixos/modules/services/web-apps/discourse.nix                         | ./nixos/tests/discourse.nix                          | ✓               | ✓                               | ✓        |         |
| ./nixos/modules/services/web-apps/discourse.nix                         | ./nixos/tests/discourse.nix                          |                | ✓                               |         |         |
| ./nixos/modules/services/web-apps/engelsystem.nix                       | ./nixos/tests/engelsystem.nix                        |                | ✓                               | ✓        |         |
| ./nixos/modules/services/web-apps/kavita.nix                            | ./nixos/tests/kavita.nix                             | ✓               |                                |         |  ✓      |
| ./nixos/modules/services/web-apps/keycloak.nix                          | ./nixos/tests/keycloak.nix                           | ✓               |                                | ✓        |         |
| ./nixos/modules/services/web-apps/lemmy.nix                             | ./nixos/tests/lemmy.nix                              |                | ✓                               | ✓        |         |
| ./nixos/modules/services/web-apps/monica.nix                            | ./nixos/tests/web-apps/monica.nix                    | ✓               |                                | ✓        | ✓        |
| ./nixos/modules/services/web-apps/ocis.nix                              | ./nixos/tests/ocis.nix                               |                |                                | ✓        |         |
| ./nixos/modules/services/web-apps/snipe-it.nix                          | ./nixos/tests/web-apps/snipe-it.nix                  | ✓               |                                | ✓        | ✓        |

Btw I have no idea how to best structure such a PR. Should I split it? Should I squash all commits? Something else?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328472
base-commit: 532781c9857c90b18c03375a6e2f87ac663d6561
