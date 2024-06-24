From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZeroTier One: ERROR: unable to parse local.conf (root element is not a JSON object)
Date: Mon, 24 Jun 2024 02:32:59 +0000
Message-ID: <322083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322083
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ZeroTier systemd service fails with following error at nixos unstable:
```
zerotier-one[50525]: ERROR: unable to parse local.conf (root element is not a JSON object)
systemd[1]: zerotierone.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: zerotierone.service: Failed with result 'exit-code'.
systemd[1]: zerotierone.service: Scheduled restart job, restart counter is at 5.
systemd[1]: zerotierone.service: Start request repeated too quickly.
systemd[1]: zerotierone.service: Failed with result 'exit-code'.
systemd[1]: Failed to start ZeroTierOne.
```
By checking that local.conf, we can see funny thing, it's literal 'null':
```
nixos ➤ sudo cat /var/lib/zerotier-one/local.conf  
null
```
Here is quick fix:
```
services.zerotierone.localConf = { 
  settings = { 
    softwareUpdate = "disable";
  };
};
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Don't have any `services.zerotierone.localConf` options
2. Start/restart zerotier service

### Notify maintainers

@sjmackenzie
@zimbatm
@ehmry
@obadz
@danielfullmer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6-zen1, NixOS, 24.11 (Vicuna), 24.11.20240622.9693852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/home/casual/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322083
