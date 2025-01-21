From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 16:53:25 +0000
Message-ID: <365057.rc1924072181@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923760712@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923760712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1924072181
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -120,8 +120,8 @@ let
>  
>    useGccForLibs = useCcForLibs
>      && libcxx == null
> +    && targetPlatform.rtlib == "libgcc"
>      && !targetPlatform.isDarwin

If someone changes it to `libgcc` on Darwin?
