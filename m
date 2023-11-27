From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.battery-health-charging: "Please install polkit from extension settings" error
Date: Mon, 27 Nov 2023 15:19:32 +0000
Message-ID: <270434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270434
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `gnomeExtensions.battery-health-charging` is enabled, the following notification appears when one logs in to Gnome:
```
Battery Health Charging error
Please install polkit from extension settings under Installation.
```
The issue remains even if polkit support is installed through the extension settings.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `gnomeExtensions.battery-health-charging`.
2. Enable it with the following `dconf` settings:
 `/org/gnome/shell/disable-user-extensions` set to `false`.
 `/org/gnome/shell/enabled-extensions` set to `[ "Battery-Health-Charging@maniacx.github.com" ]`.
3. Log in to Gnome.
4. Go to the extension settings and click on `Install` at the bottom of the `General` tab.
5. Log out and back in.

### Expected behavior
The error should not appear and the extension should run properly.

### Additional context
Logs when clicking on the `Install` button in the extension settings:
```
Nov 27 16:14:54 ev-nixos polkitd[1422]: Operator of unix-session:5 successfully authenticated as unix-user:ev to gain ONE-SHOT authorization for action org.freedesktop.policykit.exec for unix-process:71404:7785681 [/nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/bin/gjs -m /nix/store/1831r4rwifylnfc0zl8wnn3cr87zl5rf-gnome-shell-45.1/share/gnome-shell/.org.gnome.Shell.Extensions-wrapped] (owned by unix-user:ev)
Nov 27 16:14:54 ev-nixos pkexec[72683]: pam_unix(polkit-1:session): session opened for user root(uid=0) by (uid=1000)
Nov 27 16:14:54 ev-nixos pkexec[72683]: ev: Executing command [USER=root] [TTY=unknown] [CWD=/home/ev] [COMMAND=/etc/profiles/per-user/ev/share/gnome-shell/extensions/Battery-Health-Charging@maniacx.github.com/tool/installer.sh --tool-user ev install]
Nov 27 16:14:54 ev-nixos polkitd[1422]: Reloading rules
Nov 27 16:14:54 ev-nixos polkitd[1422]: Collecting garbage unconditionally...
Nov 27 16:14:54 ev-nixos polkitd[1422]: Loading rules from directory /etc/polkit-1/rules.d
Nov 27 16:14:54 ev-nixos polkitd[1422]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Nov 27 16:14:54 ev-nixos polkitd[1422]: Finished loading, compiling and executing 11 rules
Nov 27 16:14:54 ev-nixos .org.gnome.Shel[71404]: JS LOG: Battery Health Charging: stdout = Installing batteryhealthchargingctl-ev tool... Success
                                                 Installing policykit rule...Success
Nov 27 16:14:54 ev-nixos .org.gnome.Shel[71404]: JS LOG: Battery Health Charging: starus = 0

```
### Notify maintainers

@piegames Thanks a lot!
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270434
