From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 15:15:40 +0000
Message-ID: <294532.rc1523456848@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523098582@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523098582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523456848
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +, fetchurl
> +, writeScript
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "proton-ge-custom";
> +  version = "GE-Proton9-1";
> +
> +  src = fetchurl {

I'd much prefer handling the unpacking of the tarball ourselves. If we use fetchzip, it'll be unpacked and we have to try and link more files to their correct paths before we are able to alter the manifest with paths.
