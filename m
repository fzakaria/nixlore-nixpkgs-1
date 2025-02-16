From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 23:23:27 +0000
Message-ID: <382636.rc1957440750@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957436812@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957436812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957440750
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/do-not-fetch-windows-script-stubs.patch b/pkgs/development/python-modules/pex/do-not-fetch-windows-script-stubs.patch
> @@ -0,0 +1,26 @@
> +--- a/build-backend/pex_build/setuptools/build.py
> ++++ b/build-backend/pex_build/setuptools/build.py
> +@@ -79,23 +79,6 @@ def build_wheel(
> +                 (installed_file.path, installed_file) for installed_file in Record.read(fp)
> +             )
> + 
> +-        for stub in windows.fetch_all_stubs():

True - I didn't test building a PEX for different platforms. 

Would that have worked without the stubs with pex 2.29.0 or earlier? Asking because I personally never used that functionality and tests were already disabled when I added myself as a maintainer in nixpkgs. I don't use pex at all anymore and am removing myself as a maintainer here. The other maintainer @copumpkin doesn't seem to be very active on github anymore, so we could either keep it on a best-effort basis or drop it from nixpkgs altogether.

Not sure why @bengsparks opened up an upstream issue when he explicitly does *not* want to maintain this package.
