From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Mon, 27 Jan 2025 22:01:06 +0000
Message-ID: <375029.rc1931243586@nixpkgs.nixlore.dev>
In-Reply-To: <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1931243586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
> @@ -93,19 +153,38 @@ stdenv.mkDerivation rec {
> [...]
> -    # We are using a symlink that will be overwitten during installation.
> -    mkdir -p $out/lib $out/lib
> -    ln -s "$PWD/libsecret/libmock-service.so" "$out/lib/libmock-service.so"
> -    ln -s "$PWD/libsecret/libsecret-1.so.0" "$out/lib/libsecret-1.so.0"
> +  preConfigure = lib.optionalString abrmdSupport ''
> +    # Add dependencies on TCTI modules required for user‐space TPM resource
> +    # manager support so that they can be loaded at run time.
> +    mesonFlagsArray+=("-Dc_link_args=-Wl,--push-state,--no-as-needed -ltss2-tcti-tabrmd -ltss2-tcti-device -Wl,--pop-state")

Could you please also clarify if these meant for `dlopen`? Or why does the Meson not add them to NEEDED?
