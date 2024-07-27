From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Sat, 27 Jul 2024 22:05:25 +0000
Message-ID: <266565.c2254265787@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2254265787
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I need to re-open this:

```
$ LANG=C nix run nixpkgs#kmail         
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
org.kde.pim.akonadicore: "QLocalSocket: Remote closed" "/run/user/1000/akonadi/akonadiserver-cmd.socket"
org.kde.pim.akonadicore: Socket error occurred: "QLocalSocket: Remote closed"
org.kde.pim.akonadicore: Job error:  "Cannot connect to the Akonadi service." for collection: QVector()
We have an error during reading password  "Entry not found"
org.kde.pim.akonadicore: "QLocalSocket: Remote closed" "/run/user/1000/akonadi/akonadiserver-cmd.socket"
org.kde.pim.akonadicore: Socket error occurred: "QLocalSocket: Remote closed"
org.kde.pim.akonadicore: ""
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service."
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now"
We have an error during reading password  "Entry not found"
We have an error during reading password  "Entry not found"
```

I'm on NixOS 24.05 with plasma6 and just deleted all my `~/.config/.akonadi*` and `~/.local/share/akonadi*` to switch over to the sqlite driver.

Slightly related: I already have KMail, Kontact, and several PIM packages installed into my home-manager profile or my system packages. When I run kmail from there without the `nix run` part, it successfully opens. 
But when trying to add a new e-mail account I got the error window `Could not start the account wizard. Please make sure you have AccountWizard properly installed.` until I've explicitly added the `kmail-account-wizard` package. 
See [my system config](https://git.orlives.de/schmittlauch/nixconfigs/src/branch/mainline/home/modules/packages.nix) for the packages I've installed.

System details:
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                      130 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240725.a1cc729`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/sj9yrq21wbbfr5715hys3laa2qd6x471-source`
```
