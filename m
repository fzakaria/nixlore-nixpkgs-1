From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: fix cross, reduce closure size
Date: Sun, 13 Apr 2025 12:41:03 +0000
Message-ID: <396787.rc2041116707@nixpkgs.nixlore.dev>
In-Reply-To: <396787.rc2040733419@nixpkgs.nixlore.dev>
References: <396787@nixpkgs.nixlore.dev> <396787.rc2040733419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396787#discussion_r2041116707
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -104,6 +118,11 @@ buildPythonPackage rec {
>      '';
>    env.PDFIUM_PLATFORM = "system:${pdfiumVersion}";
>  
> +  # Remove references to stdenv in comments.
> +  postInstall = ''
> +    remove-references-to -t ${stdenv.cc.cc} $out/${python.sitePackages}/pypdfium2_raw/bindings.py

The bindings are the same, it just uses gcc's `sys-include/bits/types.h` for cross and the same in glibc.dev for native. I'll make a follow-up PR, thanks for checking.
