From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.154.05 -> 535.216.01
Date: Sun, 03 Nov 2024 13:15:20 +0000
Message-ID: <352468.rc1826980318@nixpkgs.nixlore.dev>
In-Reply-To: <352468.rc1826956628@nixpkgs.nixlore.dev>
References: <352468@nixpkgs.nixlore.dev> <352468.rc1826956628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352468#discussion_r1826980318
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -115,14 +115,12 @@ rec {
> [...]
> -    version = "535.154.05";
> -    sha256_64bit = "sha256-fpUGXKprgt6SYRDxSCemGXLrEsIA6GOinp+0eGbqqJg=";
> -    sha256_aarch64 = "sha256-G0/GiObf/BZMkzzET8HQjdIcvCSqB1uhsinro2HLK9k=";
> -    openSha256 = "sha256-wvRdHguGLxS0mR06P5Qi++pDJBCF8pJ8hr4T8O6TJIo=";
> -    settingsSha256 = "sha256-9wqoDEWY4I7weWW05F4igj1Gj9wjHsREFMztfEmqm10=";
> -    persistencedSha256 = "sha256-d0Q3Lk80JqkS1B54Mahu2yY/WocOqFFbZVBh+ToGhaE=";
> -
> -    patches = [ rcu_patch ];

> Patches for these drivers are pretty much all for kernel compatibility, and those fixes tend to be included with new driver releases from nvidia. So I default to just removing all patches on update and then adding them back if it breaks the build.

OK makes sense, but it means you have to test the build of this driver against any kernel branch in Nixpkgs now?
