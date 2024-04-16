From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Tue, 16 Apr 2024 23:10:52 +0000
Message-ID: <304476.rc1568027572@nixpkgs.nixlore.dev>
In-Reply-To: <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1568027572
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -113,39 +161,69 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "bindnow"
> -    "relro"
> -  ];
> -
> -  patches = lib.optionals (!useBundledLuaJIT) [
> -    ./000-remove-bundled-luajit.patch
> +  patches = [
> +    (fetchpatch {

Comment the purpose of this patch
