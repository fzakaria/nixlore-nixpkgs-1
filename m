From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 11 Apr 2025 17:06:57 +0000
Message-ID: <366922.rc2039947973@nixpkgs.nixlore.dev>
In-Reply-To: <366922.rc1978390713@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev> <366922.rc1978390713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#discussion_r2039947973
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
>      };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isWindows [

Even when we used the conditional, the value of the `patches` field was changing from undefined to an empty array due to the way `lib.optionals` is coded. So the rebuild will be triggered by this change either way. By including the patch unconditionally, I believe @SuperSandro2000 was making the point that when the patch fails to apply cleanly during an update, it will be caught during our rebuild of native libraries rather than requiring another submission of a bug specific to the MinGW targets to update the patch.
