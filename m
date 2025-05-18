From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Sun, 18 May 2025 20:36:13 +0000
Message-ID: <408480.rc2094620334@nixpkgs.nixlore.dev>
In-Reply-To: <408480.rc2094618140@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.rc2094618140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2094620334
X-GitHub-Login: zhaofengli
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

Ok, I moved all the conditionals to `package.nix`. Having to check for boot fetchurl is ugly, too. I moved the `lib.toInt (lib.versions.major sdkVersion) >= 15` logic to `package.nix` so we don't need to look into `src.passthru`.
