From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: disabling KDE Wallet (via KDE Settings) causes Chromium/Electron Apps to freeze/crash
Date: Wed, 12 Jun 2024 18:09:46 +0000
Message-ID: <319353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319353
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after a recent system update, I've noticed vscode and discord freezing for several seconds on startup (and even crashing when clicking on the frozen window)

my config for reference: https://github.com/GsakuL/mynix

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable KDE5 (wayland(?))
2. install vscode/vscodium, discord, chromium,...
3. go to KDE Settings (`systemsettings5`)  -> "KDE Wallet" -> "Wallet Preferences" Tab -> untick/disable "Enable the KDE wallet subsystem"
4. reboot/restart session
5. try to open vscode, discord....

### Expected behavior
apps not freezing

### Screenshots
![grafik](https://github.com/NixOS/nixpkgs/assets/6844160/8a515b5d-e167-4460-bb57-62cdd77519b9)


### Additional context
[discord.log](https://github.com/user-attachments/files/15808790/discord.log)
[code.log](https://github.com/user-attachments/files/15808803/code.log)
`code.log` is very verbose!

what told me that it was kde wallet are these lines:
```log
[154886:0612/191803.045185:ERROR:object_proxy.cc(577)] Failed to call method: org.kde.KWallet.isEnabled: object_path= /modules/kwalletd5: org.freedesktop.DBus.Error.NoReply: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
[154886:0612/191803.045201:ERROR:kwallet_dbus.cc(112)] Error contacting kwalletd5 (isEnabled)
[154886:0612/191803.047964:ERROR:object_proxy.cc(577)] Failed to call method: org.kde.KLauncher.start_service_by_desktop_name: object_path= /KLauncher: org.freedesktop.DBus.Error.ServiceUnknown: The name org.kde.klauncher was not provided by any .service files
[154886:0612/191803.047976:ERROR:kwallet_dbus.cc(81)] Error contacting klauncher to start kwalletd5
[154886:0612/191828.073207:ERROR:object_proxy.cc(577)] Failed to call method: org.kde.KWallet.close: object_path= /modules/kwalletd5: org.freedesktop.DBus.Error.NoReply: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
[154886:0612/191828.073228:ERROR:kwallet_dbus.cc(503)] Error contacting kwalletd5 (close)
```

"As a user", since I'm not using kwallet, I wouldn't even install it, but since it's in the list of `requiredPackages`, it will be installed. And since it would open popups on every app start, I disabled it.

I have found a [workaround](https://github.com/GsakuL/mynix/blob/main/overlays/chromium-wallet.nix) using `--password-store=basic` as a chromium argument in an overlay wrapper, but this seems more of a hack than a clean solution.
Also I don't want to enable an empty wallet, just to ""fix"" this. (yes I know, setting the same password on the wallet auto-opens it), since after all "don't need => disable"

I'm unsure if this is a upstream issue. However the logs "indicate" that kwallet is "registered but not running" (to express it in my layman's terms), which could be a "service configuration issue".

not sure if relevant, but `~/.config/kwalletrc`
```
[Wallet]
Close When Idle=true
Close on Screensaver=true
Enabled=false
First Use=false
Idle Timeout=1
Launch Manager=false
Leave Manager Open=false
Leave Open=false
Prompt on Open=false
Use One Wallet=true

[org.freedesktop.secrets]
apiEnabled=false
```

### Notify maintainers
(no maintainers listed)
@K900 because creating/touching https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/frameworks/kwallet/default.nix
@SuperSandro2000 because touching https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319353
