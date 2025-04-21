From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: drop all but 4.14.x
Date: Mon, 21 Apr 2025 07:44:54 +0000
Message-ID: <374929.rc2052088200@nixpkgs.nixlore.dev>
In-Reply-To: <374929.patch.d11c445b9329@nixpkgs.nixlore.dev>
References: <374929@nixpkgs.nixlore.dev> <374929.patch.d11c445b9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374929#discussion_r2052088200
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19223,9 +19223,7 @@ self: super: with self; {
>  
>    z3-solver =
>      (toPythonModule (
> -      (pkgs.z3.override { inherit python; }).overrideAttrs (_: {
> -        pname = "z3-solver";
> -      })
> +      pkgs.z3.override { python3 = python; }

This pname change was causing a bunch of unnecessary rebuilds.
