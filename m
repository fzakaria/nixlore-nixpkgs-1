From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: fix cross, reduce closure size
Date: Sat, 12 Apr 2025 20:17:28 +0000
Message-ID: <396787.rc2040733419@nixpkgs.nixlore.dev>
In-Reply-To: <396787.patch.a2882f7379a5@nixpkgs.nixlore.dev>
References: <396787@nixpkgs.nixlore.dev> <396787.patch.a2882f7379a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396787#discussion_r2040733419
X-GitHub-Login: uninsane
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

i notice native builds also have references to `glibc.dev` in comments in this same file. if you're feeling curious, could be worth looking into (does cross not have those references because it's not building all the same bindings as native builds?); maybe adding `-t ${glibc.dev}` here too. hardly a blocker though.
