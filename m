From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Tue, 21 Jan 2025 20:51:38 +0000
Message-ID: <375029.rc1924348570@nixpkgs.nixlore.dev>
In-Reply-To: <375029.rc1924336726@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.rc1924336726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1924348570
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
> @@ -99,25 +115,80 @@ stdenv.mkDerivation rec {
> [...]
> +            --tcti="swtpm:path=$swtpm/sock" \
> +            --allow-root \
> +            --flush-all \
> +            --session &
> +
> +          export TCTI="tabrmd:bus_type=session"
> +        ''
> +        + lib.optionalString (!abrmdSupport) ''

It is only needed if the `tabrmd` TCTI module has not already been linked during compile time.

`abrmdSupport`:
  - `true`: Test binaries will locate the `tabrmd` module through the `DT_RUNPATH` and `DT_NEEDED` entries in `libsecret-1.so` added at compile‐time. Allow tests to fail if not properly linked, because they are needed at run‐time.
  - `false`: Test binaries will locate the `tabrmd` module through the `LD_LIBRARY_PATH` environment variable. It is only required during testing because the TPM emulator `swtpm` lacks an integrated resource manager.
