From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:04:10 +0000
Message-ID: <398815.rc2044266009@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044245005@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044266009
X-GitHub-Login: phanirithvij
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

> Is this required? As far as I know, the style of sha256 suffix only used for process plugins.

Yeah I just realised, since I am writing a `plugin.wasm` file, it can be used directly. no sha256 is required. so I will change it back to sri hash

> Dprint plugins can provide json schema for configurations, using mkDerivation might include these files in future.

I think I am setting it in `initConfig` in passthru already.
