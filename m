From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: fix and enable strictDeps
Date: Fri, 06 Jun 2025 06:39:10 +0000
Message-ID: <413602.rc2131602671@nixpkgs.nixlore.dev>
In-Reply-To: <413602.rc2131488092@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev> <413602.rc2131488092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602#discussion_r2131602671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
> @@ -24,11 +24,17 @@ stdenv.mkDerivation rec {
>      "--localstatedir=$out/var"
>    ];
>  
> +  nativeBuildInputs = [
> +    sqlite

It just checks for sqlite on $PATH, I think. $out depends on the correct sqlite. I'll have a look in the build script.
