From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Sun, 18 May 2025 20:24:23 +0000
Message-ID: <408480.rc2094618140@nixpkgs.nixlore.dev>
In-Reply-To: <408480.patch.96f3d39315bd@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.patch.96f3d39315bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2094618140
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  # Tricky: fetchSDK cannot be called with boot fetchurl
> +  isBoot = stdenv.name != "stdenv-darwin";
> +
> +  passthru = super.src.passthru or { };
> +  includeMan = passthru ? includeMan && passthru.includeMan;
> +in
> +if !isBoot && includeMan then

I apologize for not documenting this. There’s a blank `README.md` that I haven’t gotten back to writing yet. The SDK is built out of a series of overlays. The intent is they do what they do unconditionally with `package.nix` determining which overlays are applied. This condition should be moved there.
