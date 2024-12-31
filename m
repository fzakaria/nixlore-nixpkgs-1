From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Paperless thinks that consumption dir doesn't exist
Date: Tue, 31 Dec 2024 13:10:29 +0000
Message-ID: <369663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369663
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm trying to setup paperless, but it keeps failing to install with an incorrect error:

## Steps To Reproduce

Steps to reproduce the behavior:

Use configuration
```nix
{
  config = {
    services = {
      paperless = {
        enable = true;
        dataDir = "/mnt/data/paperless";
        settings = {
          PAPERLESS_OCR_LANGUAGE = "deu+eng";
        };
        consumptionDir = "/mnt/data/share/feed_paperless";
        consumptionDirIsPublic = true;
        address = "0.0.0.0";
      };
    };
  };
}
```
where `/mnt/data` (obviously) is an external drive, mounted at boot. This should not play a role but who knows

then `nixos-rebuild test --flake . --use-remote-sudo` (errors), then `sudo journalctl -xeu paperless-scheduler`

observe error
```
A start job for unit paperless-scheduler.service has begun execution.
░░ 
░░ The job identifier is 10015.
Dez 31 13:59:43 m-testserver paperless-scheduler-pre-start[68833]: SystemCheckError: System check identified some issues:
Dez 31 13:59:43 m-testserver paperless-scheduler-pre-start[68833]: ERRORS:
Dez 31 13:59:43 m-testserver paperless-scheduler-pre-start[68833]: ?: PAPERLESS_CONSUMPTION_DIR is set but doesn't exist.
Dez 31 13:59:43 m-testserver paperless-scheduler-pre-start[68833]:         HINT: Create a directory at /mnt/data/share/feed_paperless
Dez 31 13:59:43 m-testserver systemd[1]: paperless-scheduler.service: Control process exited, code=exited, status=1/FAILURE
```
but
```
❯ ll /mnt/data/share
drwxrwxrwx     - root     root  31 Dez 13:58  feed_paperless/
```
## Expected behavior

Paperless should work, as clearly the directory is being created and is present

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241229.5fd905e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/rr7d85v1y7fr32dpidnqj6qzschrxsfd-source`
```
## Notify maintainers

@SuperSandro2000 @erikarvstedt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369663
