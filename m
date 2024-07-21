From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 16:53:50 +0000
Message-ID: <326272.rc1685777271@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732416@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685777271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      mkdir $out
> +      cp -r . $out
> +    '';
> +  };
> +
> +  # wraps `fopen()` for finding firmware files
> +  wrapperLibName = "wrapper-lib.so";
> +  wrapperLib = stdenv.mkDerivation {

I do not really recall how ELF symbol resolution and `--rename-dynamic-symbols` specifically works. You are probably right that this is less invasive than `LD_PRELOAD`.

Ideally, we would modify `libredirect` to allow using it with `--rename-dynamic-symbols` but we do not need to do that here.
