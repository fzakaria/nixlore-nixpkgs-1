From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpat: init at 1.3.0
Date: Wed, 04 Mar 2026 02:27:59 +0000
Message-ID: <384907.rc2881460365@nixpkgs.nixlore.dev>
In-Reply-To: <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev> <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907#discussion_r2881460365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpat/package.nix b/pkgs/by-name/mc/mcpat/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  + lib.optionalString (!stdenv.hostPlatform.isx86) ''
> +    substituteInPlace mcpat.mk \
> +      --replace-fail "-msse2 -mfpmath=sse" ""
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -f makefile

Please use makeFlags to also preserve the default -j
