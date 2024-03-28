From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: include /lib/firmware/edid
Date: Thu, 28 Mar 2024 10:44:47 +0000
Message-ID: <299300.c2024891095@nixpkgs.nixlore.dev>
In-Reply-To: <299300@nixpkgs.nixlore.dev>
References: <299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299300#issuecomment-2024891095
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How big is this `edid` file typically?

from what I observed it is in low multiples of 128 bytes (size of a single entry) per file:
- https://github.com/akatrevorjay/edid-generator always outputs a single profile per file
- https://github.com/linuxhw/EDID files could have low-multiples of that, my Asus PG278Q has 2 profiles resulting in 256 bytes

```
kdn@oams ~/d/g/N/nixpkgs (support-initrd-edid)> ls -la "$(nix build 'nixpkgs#edid-generator' --no-link --print-out-paths)/lib/firmware/edid"
total 60
dr-xr-xr-x 2 root root  12 Jan  1  1970 .
dr-xr-xr-x 3 root root   3 Jan  1  1970 ..
-r--r--r-- 2 root root 128 Jan  1  1970 1024x768.bin
-r--r--r-- 2 root root 128 Jan  1  1970 1280x1024.bin
-r--r--r-- 2 root root 128 Jan  1  1970 1280x720.bin
-r--r--r-- 2 root root 128 Jan  1  1970 1600x1200.bin
-r--r--r-- 2 root root 128 Jan  1  1970 1680x1050.bin
-r--r--r-- 2 root root 128 Jan  1  1970 1920x1080.bin
-r--r--r-- 2 root root 128 Jan  1  1970 2560x1440.bin
-r--r--r-- 2 root root 128 Jan  1  1970 2880x1800.bin
-r--r--r-- 2 root root 128 Jan  1  1970 3840x2160.bin
-r--r--r-- 2 root root 128 Jan  1  1970 800x600.bin
```

```
kdn@oams ~/d/g/N/nixpkgs (hardware-firmware-edid-fix)> nix run '.#linuxhw-edid-fetcher' -- PG278Q 2014 2>/dev/null | wc -c
256
```
