From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Tue, 10 Jun 2025 20:14:51 +0000
Message-ID: <407400.c2960473167@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#issuecomment-2960473167
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a bunch of environment variables, presumably for Plasma support, that use individual paths to packages: 
```
NIXPKGS_QT6_QML_IMPORT_PATH=/nix/store/lc4db2kpfvvaz8zz8pl4fc1114vksqfj-knewstuff-6.14.0/lib/qt-6/qml:...
QT_PLUGIN_PATH=/nix/store/05g84wz8a68sr5i2z6pzy46ih2skchyq-qqc2-desktop-style-6.14.0/lib/qt-6/plugins:...
XCURSOR_PATH=~/.local/share/icons:~/.icons:/nix/store/hvc5jic72cq9kpayds1cm04gd0vj29by-plasma-workspace-6.3.5/share/icons:...
XDG_CONFIG_DIRS=~/.config/kdedefaults:/nix/store/hvc5jic72cq9kpayds1cm04gd0vj29by-plasma-workspace-6.3.5/etc/xdg:...
XDG_DATA_DIRS=/nix/store/bjrqkrm8mk3kdzk29hw2machizj1y4ac-yakuake-25.04.2/share:/nix/store/xavq2kp1h7z0kgx3zzgp62v30slqxan9-kstatusnotifieritem...
```
How much work would it be consolidating all the paths from individual paths into a single directory in say `/run/current-system/sw/` or equivalent?

Thanks for all the work maintaining Plasma!
