From: "mti" <mti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mirakurun: should set fetchSubmodule = true; and other issues
Date: Sun, 27 Apr 2025 16:44:30 +0000
Message-ID: <402314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402314
X-GitHub-Login: mti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are several issues that make the nixpkgs version of mirakurun not work as is:

1. The `fetchFromGithub` command does not include `fetchSubmodules = true;` but this is necessary to obtain certain files like those from the Chinachu:dvbconf-for-isdb repository that mirakurun relies on for basic operation;
2. The mirakurun *module* defines an `allowSmartCardAccess` option that is supposed to install a polkit rule to enable access to the smart card reader for the `mirakurun` user, but while a file defining such a rule is copied to the nix store, it is not actually installed by the module. This file should probably be linked from `/etc/polkit-1/rules.d/` with `systemd.tmpfiles`, or the rule added to `security.polkit.extraConfig`, whichever is the correct approach;
3. The mirakurun server, or at least its default configuration for tuners, also relies on some aribb25 decoding program being installed and in the PATH of the service (specifically `arib-b25-stream-test`, usually the version available as an npm package, although more efficient re-implementations also exist). Pulling the npm package would be nice; failing that, documenting that this is needed would be a good idea.

### Steps To Reproduce
I am assuming that the tester has a working ISDB-T/S tuner adapter, and for issues 2 and 3, a working smart card reader with the necessary B-CAS card for stream decryption properly inserted.

For issue 1:
- install mirakurun with maximum logLevel: `service.mirakurun.enable = true; service.mirakurun.serverSettings.logLevel = 3;`
- after the tuner adapters are recognized, notice that the logs are full of lines like `TunerDevice#1 > ./config/dvbconf-for-isdb/conf/dvbv5_channels_isdbt.conf: No such file or directory`.

For issue 2:
- install the mirakurun service as above (note that `allowSmartCardAccess` is true by default, but one can set it to true to be extra sure);
- run `nix-shell -p pcsc-tools --run 'sudo -u mirakurun pcsc_scan'` and notice that one gets an Access Denied error, instead of a successful connection to the smart card as expected.

For issue 3:
- install mirakurun as above;
- notice that the logs are full of lines like `Error: spawn arib-b25-stream-test ENOENT`

### Expected behavior
Mirakurun should correctly expose the tuner adapters and decrypt streams in the presence of a B-CAS card, similarly to when it is installed as a container as documented upstream.

### Additional context
I realize that while issue 1 is clearly a bug report for the package, issue 2 is a bug report for the mirakurun service (and issue 3 is kind of in-between?), but it sounded more logical to consolidate them into one.

I am happy to provide a pull request to address the issues if you indicate how you would prefer to have them solved (issue 1 is really an obvious two-line change, but issues 2 and 3 could go several ways, I suppose). Would it also be desirable to upgrade to the latest upstream version?

### Notify maintainers
@midchildan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250406.a880f49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/y4v9q44b718p1b5rzf0njb0c7gm9xp45-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402314
