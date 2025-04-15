From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 10:50:56 +0000
Message-ID: <398815.rc2044245005@nixpkgs.nixlore.dev>
In-Reply-To: <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044245005
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -12,28 +16,26 @@ let
> [...]
> -      inherit
> -        hash
> -        url
> -        pname
> -        version
> -        ;
> -      name = "${pname}-${version}.wasm";
> +    stdenv.mkDerivation (finalAttrs: {

👍 for translating to mkDerivation, keeping the file extensions, and decoupling pname.

- It makes simple to add checkPhase when addressing issues like https://github.com/NixOS/nixpkgs/pull/370188
- Dprint plugins can provide json schema for configurations, using mkDerivation might include these files in future.
