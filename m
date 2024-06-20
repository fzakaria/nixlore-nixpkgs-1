From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeamViewer 15.49.2: Window for remote connection does not appear
Date: Thu, 20 Jun 2024 19:51:36 +0000
Message-ID: <321333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321333
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using teamviewer with `services.teamviewer.enable = true;` I can not connect to remote hosts.

The connection is established, but the window does not appear. If i try to connect to the same host again, I receive the message that I already have a connection open.

TeamViewer is working as expected on EndeavourOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open TeamViewer
2. Connect to any host
3. Window for password appears
4. Window for connected host does not appear
5. Connect to the same host again
6. Message "you are already connected" appears
7. On the host computer it says that Im connected

### Additional context
It seems like its the same bug as https://github.com/NixOS/nixpkgs/issues/300937

I also get the same errors in my log file [teamviewer.log](https://github.com/user-attachments/files/15919414/teamviewer.log)
```
$ cat ~/.local/share/teamviewer15/logfiles/TeamViewer15_Logfile.log
...
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/ClientWindow/RCClientRemoteScreenWindow.qml:176:2: Type RemoteControlToolbar unavailable, Errorcode=11
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/ClientWindow/RemoteControlToolbar.qml:14:1: Type ToolbarContainer unavailable, Errorcode=11
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/ClientWindow/RCClient/ToolbarContainer.qml:51:2: Type PerryRoundangle unavailable, Errorcode=11
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/QuickCommon/Style/PerryRoundangle.qml:7:1: Type PerryDropShadowItem unavailable, Errorcode=11
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/QuickCommon/Style/PerryDropShadowItem.qml:26:16: Type PerryDropShadow unavailable, Errorcode=11
2024/06/20 21:39:47.672  2932  2932 GW2!! QML load error: qrc:/ui/QuickCommon/Style/PerryDropShadow.qml:1:1: module "QtGraphicalEffects" is not installed, Errorcode=11
...
```
### Notify maintainers
@ifurther @jagajaga @jraygauthier @gador

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5, NixOS, 24.11 (Vicuna), 24.11.20240618.c00d587`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/pfqbxdicyksnqda6h5xv285sx7vamwzd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321333
