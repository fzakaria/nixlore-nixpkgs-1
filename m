From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 23:02:55 +0000
Message-ID: <382636.rc1957436812@nixpkgs.nixlore.dev>
In-Reply-To: <382636@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957436812
X-GitHub-Login: jsirois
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

This creates a broken Pex distribution since Pex has always support creating a PEX for a target platform while running from a totally different platform. If a Nix user wants to build a PEX for Windows users, they'll get an ugly error with this patch. Not using Nix, but say some Linux distro or macOS straight up, they won't get the error.
