From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Sat, 06 Apr 2024 02:10:37 +0000
Message-ID: <296713.c2040880341@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2040880341
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol are the .desktop files working for you?

After installing both 64-bit and 32-bit versions from nixpkgs master, only one version is in my system path. It happens to be the 32-bit version.

```
ls -l /run/current-system/sw/bin/etl*
lrwxrwxrwx 1 root root 60 Jan  1  1970 /run/current-system/sw/bin/etl -> /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/bin/etl
lrwxrwxrwx 1 root root 63 Jan  1  1970 /run/current-system/sw/bin/etlded -> /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/bin/etlded

$ ls -l /run/current-system/sw/share/applications/com.etlegacy.ETLegacy.*
lrwxrwxrwx 1 root root 106 Jan  1  1970 /run/current-system/sw/share/applications/com.etlegacy.ETLegacy.i386.desktop -> /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/share/applications/com.etlegacy.ETLegacy.i386.desktop
lrwxrwxrwx 1 root root 108 Jan  1  1970 /run/current-system/sw/share/applications/com.etlegacy.ETLegacy.x86_64.desktop -> /nix/store/sgcr2jhsaa65d1vbk5wn8kx18jmk6gm4-etlegacy/share/applications/com.etlegacy.ETLegacy.x86_64.desktop
```

Here's 64-bit:

```
$ ls -l /nix/store/sgcr2jhsaa65d1vbk5wn8kx18jmk6gm4-etlegacy/bin
total 32
-r-xr-xr-x 1 root root 15960 Jan  1  1970 etl
-r-xr-xr-x 1 root root 15960 Jan  1  1970 etlded

$ file /nix/store/sgcr2jhsaa65d1vbk5wn8kx18jmk6gm4-etlegacy/bin/etl
/nix/store/sgcr2jhsaa65d1vbk5wn8kx18jmk6gm4-etlegacy/bin/etl: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped

$ cat /nix/store/sgcr2jhsaa65d1vbk5wn8kx18jmk6gm4-etlegacy/share/applications/com.etlegacy.ETLegacy.x86_64.desktop 
[Desktop Entry]
Type=Application
Name=ET: Legacy (x86 64-bit)
GenericName=World War II first-person shooter
Comment=World War II first-person shooter
Icon=etl
Exec=etl.x86_64 +connect %u
Terminal=false
MimeType=x-scheme-handler/et;
Categories=Game;ActionGame;
StartupNotify=false
Keywords=team-based;multiplayer;tactical;WWII;enemy;territory;etl;etlegacy;
PrefersNonDefaultGPU=true
```

And here's 32-bit:
```
$ ls -l /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/bin/
total 32
-r-xr-xr-x 1 root root 14984 Jan  1  1970 etl
-r-xr-xr-x 1 root root 14984 Jan  1  1970 etlded

$ file /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/bin/etl
/nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/bin/etl: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/bn5cl9yi838qkhqwankvzhjd33aqn2pp-glibc-2.39-5/lib/ld-linux.so.2, for GNU/Linux 3.10.0, not stripped

$ cat /nix/store/nr3sv79sdawy5gcs8xfizclvp9f9x5xm-etlegacy/share/applications/com.etlegacy.ETLegacy.i386.desktop 
[Desktop Entry]
Type=Application
Name=ET: Legacy (x86 32-bit)
GenericName=World War II first-person shooter
Comment=World War II first-person shooter
Icon=etl
Exec=etl.i386 +connect %u
Terminal=false
MimeType=x-scheme-handler/et;
Categories=Game;ActionGame;
StartupNotify=false
Keywords=team-based;multiplayer;tactical;WWII;enemy;territory;etl;etlegacy;
PrefersNonDefaultGPU=true
```

As you can see, for me the `.desktop` files are unusable, and in fact I don't have the 64-bit version of ET in my system path at all.
