From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 22 Mar 2025 20:52:29 +0000
Message-ID: <390021.rc2008910494@nixpkgs.nixlore.dev>
In-Reply-To: <390021.patch.32d461c57db3@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev> <390021.patch.32d461c57db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#discussion_r2008910494
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
> @@ -20,6 +21,7 @@ makeSetupHook {
>          cc.isClang && !cc.stdenv.hostPlatform.isDarwin
>        ) "--ld-path=${cc.targetPrefix}ld"
>      }";
> +    static = lib.optionalString stdenv.targetPlatform.isStatic "-static";

I see that the `makeStaticBinaries` adapters for darwin differs and adds `-static-libgcc` instead.

Instead of rolling our own - should we maybe just pass `NIX_CFLAGS_LINK` on? And possibly `NIX_CFLAGS_COMPILE` as well, while at it?
