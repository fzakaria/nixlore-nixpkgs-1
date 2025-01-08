From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Wed, 08 Jan 2025 17:16:27 +0000
Message-ID: <345554.rc1907531803@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1907517636@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1907517636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1907531803
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
> @@ -13,13 +19,42 @@ stdenv.mkDerivation rec {
> [...]
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "DEP_CXX:=$(CXX)"
> +  ];
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "PR-38-Fix-for-Apple-Silicon.patch";

Nice!
