From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] man-db: fix build on Darwin (second attempt)
Date: Fri, 11 Oct 2024 20:50:29 +0000
Message-ID: <347936.rc1797412762@nixpkgs.nixlore.dev>
In-Reply-To: <347936.patch.0a83616ca990@nixpkgs.nixlore.dev>
References: <347936@nixpkgs.nixlore.dev> <347936.patch.0a83616ca990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347936#discussion_r1797412762
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -14,6 +14,9 @@
>  , zstd
>  }:
>  
> +let
> +  useLibiconvReal = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;

Perhaps
```suggestion
  libiconv' = if stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv;
```
so that we don’t have to duplicate the logic in `buildInputs` and `nativeBuildInputs`. (Though of course the name isn’t particularly great.)
