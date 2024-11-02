From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sat, 02 Nov 2024 15:18:11 +0000
Message-ID: <351647.c2453020887@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2453020887
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,
Thank you for taking the time on this! Much appreciated.

Here's the PenTabletrc file:
[PenTabletrc.zip](https://github.com/user-attachments/files/17607331/PenTabletrc.zip)

It seems that the file keeps a reference to the last imported (or exported?) file here so just to be sure it wasn't somehow loading from it I deleted them and when I restarted the app and system, the app seems to keep the settings saved correctly regardless.

As far as I can tell, it is successfully saving and loading the config file to `/var/lib/pentablet/conf/xppen/config.xml`. In case you want to look into there, here are the 3 files in that folder:
[Archive.zip](https://github.com/user-attachments/files/17607361/Archive.zip)

1. `config.xml` - As far as I can tell is the current app config it loads as it starts up. These are mentioned when running `PenTablet` in the terminal:
```
Function  LoadConfig success

*a little lower down*

open file "/var/lib/pentablet/conf/xppen/config.xml
````

2. `language.ini` - Translation strings for different languages.
3. `name_config.ini` -  List of PIDs for all supported devices / dongles.

---

When trying to run the app as sudo from the terminal I get the following and the app doesn't start:
```bash
[damian@nixos-desktop:~]$ sudo PenTablet
[sudo] password for damian: 
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
QtLockedFile::lock(): file is not opened
QtLockedFile::lock(): file is not opened
```

---

Looks like the app is actually running under Wayland not Xwayland. I did a simple test with `xeyes` and ran `xlsclients -l` to confirm this.

When I have a chance I'll try getting X11 on my system and see how much of this can be replicated so we know if Wayland is to blame.
