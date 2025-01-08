From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Wed, 08 Jan 2025 17:04:50 +0000
Message-ID: <345554.rc1907517636@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.638fe294cdf6@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.638fe294cdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1907517636
X-GitHub-Login: FliegendeWurst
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

This one is included in 1.1.5, maybe we should just update to that version?
