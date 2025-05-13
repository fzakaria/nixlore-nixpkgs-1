From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: Certificate renewal was successful but certificates were not replaced in /var/lib/acme due to case-sensitivity
Date: Tue, 13 May 2025 10:54:26 +0000
Message-ID: <406733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406733
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

lego, which is used to get certificates from LE, does save the certificates with an all lower-case filename. This behaviour changed recently, but it is not documented in the lego changelogs.
This leads to failing certificate renewals for domains with uppercase letters, because the files cannot be copied to /var/lib/acme or old, existing files from older lego versions are copied to /var/lib/acme.

### Steps to reproduce

Set [security.acme.certs.<name>.domain](https://search.nixos.org/options?channel=24.11&show=security.acme.certs.%3Cname%3E.domain&from=0&size=50&sort=relevance&type=packages&query=acme.certs.) to a domain with upper-cased letters.
It should fail the copying of certificates to /var/lib/acme.

### Expected behaviour

Certificate should renew correctly or an error should be raised to only use lower-cased domains.

### Screenshots

_No response_

### Relevant log output
```console
May 11 11:09:25 IHVS0477-PROMTAIL-WANCORE systemd[1]: acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.service: Consumed 238ms CPU time, 20.1M memory peak, 9.7K incoming IP traffic, 3.3K outgoing IP traffic.
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE systemd[1]: Starting Renew ACME certificate for IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de...
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: Waiting to acquire lock /run/acme/1.lock
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: Acquired lock /run/acme/1.lock
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + set -euo pipefail
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + echo 037d1a56060d926e5027
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + cmp -s domainhash.txt certificates/domainhash.txt
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + '[' -e certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.key ']'
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + '[' -e certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt ']'
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44424]: ++ find accounts -name letsencrypt@wobcom.de.key
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + '[' -n accounts/acme-v02.api.letsencrypt.org/letsencrypt@wobcom.de/keys/letsencrypt@wobcom.de.key ']'
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + lego --accept-tos --path . -d IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de --email letsencrypt@wobcom.de --key-type ec256 --dns pdns renew --no-random-sleep --days 30
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:25 [INFO] [IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Trying renewal with -142 hours remaining
May 12 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:25 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de, IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Obtaining bundled SAN certificate
May 12 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz/2210896125/516272332977
May 12 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] acme: authorization already valid; skipping challenge
May 12 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de, IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Validations succeeded; requesting certificates
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44425]: 2025/05/12 11:09:29 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] Server responded with a certificate.
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + mv domainhash.txt certificates/
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + chown acme:acme certificates/domainhash.txt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.crt certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.issuer.crt certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.issuer.crt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.json certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.json certificates/ihvs0477-promtail-wancore.infra.wobcom.de.key certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.key
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + cmp -s certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt out/fullchain.pem
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + chmod 640 out/cert.pem out/chain.pem out/fullchain.pem out/full.pem out/key.pem
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: + echo 'Releasing lock /run/acme/1.lock'
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[44421]: Releasing lock /run/acme/1.lock
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE systemd[1]: acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.service: Deactivated successfully.
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE systemd[1]: Finished Renew ACME certificate for IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.
May 12 11:09:29 IHVS0477-PROMTAIL-WANCORE systemd[1]: acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.service: Consumed 213ms CPU time, 19.2M memory peak, 16K written to disk, 18.5K incoming IP traffic, 7.1K outgoing IP traffic.
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE systemd[1]: Starting Renew ACME certificate for IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de...
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: Waiting to acquire lock /run/acme/1.lock
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: Acquired lock /run/acme/1.lock
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + set -euo pipefail
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + echo 037d1a56060d926e5027
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + cmp -s domainhash.txt certificates/domainhash.txt
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + '[' -e certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.key ']'
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + '[' -e certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt ']'
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45053]: ++ find accounts -name letsencrypt@wobcom.de.key
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + '[' -n accounts/acme-v02.api.letsencrypt.org/letsencrypt@wobcom.de/keys/letsencrypt@wobcom.de.key ']'
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + lego --accept-tos --path . -d IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de --email letsencrypt@wobcom.de --key-type ec256 --dns pdns renew --no-random-sleep --days 30
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:25 [INFO] [IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Trying renewal with -166 hours remaining
May 13 11:09:25 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:25 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de, IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Obtaining bundled SAN certificate
May 13 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz/2210896125/516272332977
May 13 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] acme: authorization already valid; skipping challenge
May 13 11:09:26 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:26 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de, IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de] acme: Validations succeeded; requesting certificates
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45054]: 2025/05/13 11:09:30 [INFO] [ihvs0477-promtail-wancore.infra.wobcom.de] Server responded with a certificate.
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + mv domainhash.txt certificates/
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + chown acme:acme certificates/domainhash.txt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.crt certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.issuer.crt certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.issuer.crt certificates/ihvs0477-promtail-wancore.infra.wobcom.de.json certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.json certificates/ihvs0477-promtail-wancore.infra.wobcom.de.key certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.key
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + cmp -s certificates/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt out/fullchain.pem
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + chmod 640 out/cert.pem out/chain.pem out/fullchain.pem out/full.pem out/key.pem
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: + echo 'Releasing lock /run/acme/1.lock'
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de-start[45050]: Releasing lock /run/acme/1.lock
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE systemd[1]: acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.service: Deactivated successfully.
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE systemd[1]: Finished Renew ACME certificate for IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.
May 13 11:09:30 IHVS0477-PROMTAIL-WANCORE systemd[1]: acme-IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.service: Consumed 214ms CPU time, 19.9M memory peak, 24K written to disk, 18.5K incoming IP traffic, 7.1K outgoing IP traffic.

[root@IHVS0477-PROMTAIL-WANCORE:/var/lib/acme/.lego/IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de/ea2cb3d6e3306a4e6c28]# ls -lash
total 44K
4.0K drwxr-x--- 2 acme acme 4.0K May 13 12:29 .
4.0K drwxr-x--- 4 acme acme 4.0K May 13 12:04 ..
4.0K -rw-r--r-- 1 acme acme   21 May 13 12:29 domainhash.txt
4.0K -rw------- 1 acme acme 2.9K May 13 11:09 ihvs0477-promtail-wancore.infra.wobcom.de.crt
4.0K -rw-r----- 1 acme acme 2.9K Feb  5 12:38 IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.crt
4.0K -rw------- 1 acme acme 1.6K May 13 11:09 ihvs0477-promtail-wancore.infra.wobcom.de.issuer.crt
4.0K -rw-r----- 1 acme acme 1.6K Feb  5 12:38 IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.issuer.crt
4.0K -rw------- 1 acme acme  262 May 13 11:09 ihvs0477-promtail-wancore.infra.wobcom.de.json
4.0K -rw-r----- 1 acme acme  262 Feb  5 12:38 IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.json
4.0K -rw------- 1 acme acme  227 May 13 11:09 ihvs0477-promtail-wancore.infra.wobcom.de.key
4.0K -rw-r----- 1 acme acme  227 Feb  5 12:38 IHVS0477-PROMTAIL-WANCORE.infra.wobcom.de.key
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.20250305.646b578`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jwagner/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jwagner/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jwagner/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jwagner/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vyfqgaip2hbylhhm1lci1zfvxv6a5g28-lix-2.92.0/share`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406733
