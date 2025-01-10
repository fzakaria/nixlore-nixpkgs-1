From: "juergjue" <juergjue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Fri, 10 Jan 2025 17:58:07 +0000
Message-ID: <368365.c2583388610@nixpkgs.nixlore.dev>
In-Reply-To: <368365@nixpkgs.nixlore.dev>
References: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365#issuecomment-2583388610
X-GitHub-Login: juergjue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi kleifgch, thanks for your answer.

I have installed nixGL according https://github.com/nix-community/nixGL and tried it, but it fails again. This is what I did after nixGL installation

```
nix-env --delete-generations old
nix-collect-garbage -d 
nix-shell -p nextcloud-client
```

Now when I run nixGL nextcloud this is the error:

```
[nix-shell:~]$ nixGL nextcloud
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.

(process:70281): Gtk-WARNING **: 17:59:52.265: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 17:59:52.265: Failed to load module "xapp-gtk3-module"
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
nextcloud.gui.application: Migrating old config from "/home/juergen/.local/share/Nextcloud" to "/home/juergen/.config/Nextcloud"
nextcloud.gui.application: Failed to move the old config directory to its new location ( "/home/juergen/.local/share/Nextcloud" to "/home/juergen/.config/Nextcloud" )
nextcloud.gui.application: Will move the individual files QList("Nextcloud_sync.log")
nextcloud.gui.application: Fallback move of  "Nextcloud_sync.log" also failed
```
