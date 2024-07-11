From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?gcalcli:_Runtime_error_=E2=80=9CNo_module_named_'google.api=5Fc?= =?utf-8?q?ore'=E2=80=9D?=
Date: Thu, 11 Jul 2024 17:18:53 +0000
Message-ID: <326353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326353
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

gcalcli fails to run due to a missing dependency:
```console
$ nix-shell --packages 'gcalcli' --run 'gcalcli --help'
Traceback (most recent call last):
  File "/nix/store/8q80dnfzn6gm10ps7c5xv14bnalmrxds-gcalcli-4.3.0/bin/.gcalcli-wrapped", line 6, in <module>
    from gcalcli.cli import main
  File "/nix/store/8q80dnfzn6gm10ps7c5xv14bnalmrxds-gcalcli-4.3.0/lib/python3.11/site-packages/gcalcli/cli.py", line 30, in <module>
    from gcalcli.gcal import GoogleCalendarInterface
  File "/nix/store/8q80dnfzn6gm10ps7c5xv14bnalmrxds-gcalcli-4.3.0/lib/python3.11/site-packages/gcalcli/gcal.py", line 31, in <module>
    from apiclient.discovery import build
  File "/nix/store/wjf5fh0s5iq56852n7qxkv7m07018k27-python3.11-google-api-python-client-2.126.0/lib/python3.11/site-packages/apiclient/__init__.py", line 3, in <module>
    from googleapiclient import channel, discovery, errors, http, mimeparse, model
  File "/nix/store/wjf5fh0s5iq56852n7qxkv7m07018k27-python3.11-google-api-python-client-2.126.0/lib/python3.11/site-packages/googleapiclient/discovery.py", line 42, in <module>
    import google.api_core.client_options
ModuleNotFoundError: No module named 'google.api_core'
```
### Notify maintainers

@nocoolnametom

### Metadata
```console
$ nix-shell --packages 'nix-info' --run 'nix-info --markdown'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.05 (Uakari), 24.05.2150.89c49874fb15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nix-math, nixos-24.05, nixos-hardware, nixseparatedebuginfod"`
 - channels(ak): `"community-vscode-extensions, home-manager-23.11.tar.gz, nix-colors, rust-overlay, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326353
