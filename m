From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: support cross compilation
Date: Mon, 12 Aug 2024 21:23:29 +0000
Message-ID: <334097.rc1714384170@nixpkgs.nixlore.dev>
In-Reply-To: <334097.rc1714228921@nixpkgs.nixlore.dev>
References: <334097@nixpkgs.nixlore.dev> <334097.rc1714228921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334097#discussion_r1714384170
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
> @@ -14,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    substituteInPlace Makefile --replace-fail \
> +      'PAGE_SIZE=$(shell getconf PAGE_SIZE)' \
> +      "PAGE_SIZE=$(${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe getconf} PAGE_SIZE)"
> +  '';
> +

✅ done
