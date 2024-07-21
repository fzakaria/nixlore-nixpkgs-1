From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 16:59:49 +0000
Message-ID: <326272.rc1685778207@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732730@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685778207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    '';
> +  };
> +in stdenv.mkDerivation {
> +  pname = "libfprint-2-tod1-broadcom";
> +  inherit src version;
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];
> +  nativeBuildInputs = [ autoPatchelfHook patchelfUnstable ];

I meant more like why is the default `patchelf` not sufficient – for example, if `--rename-dynamic-symbols` is not available on `patchelf`. This will help future maintainers to decide if it is fine to switch to regular `patchelf` when it is eventually updated.
