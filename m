From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashfocus: Add missing procps dependency
Date: Thu, 12 Sep 2024 13:59:52 +0000
Message-ID: <341358.rc1756934224@nixpkgs.nixlore.dev>
In-Reply-To: <341358.patch.f9acaa00195a@nixpkgs.nixlore.dev>
References: <341358@nixpkgs.nixlore.dev> <341358.patch.f9acaa00195a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341358#discussion_r1756934224
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/flashfocus/default.nix b/pkgs/misc/flashfocus/default.nix
> @@ -18,6 +18,7 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeBuildInputs = with python3Packages; [
>      setuptools
> +    procps

This won't work, the package will just be available during the build.

Do the same thing as the nc replacement above but with `getExe'` because procps has many executables
