From: "lontivero" <lontivero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Mon, 07 Apr 2025 00:20:16 +0000
Message-ID: <395909.rc2030317633@nixpkgs.nixlore.dev>
In-Reply-To: <395909.rc2030151793@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.rc2030151793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2030317633
X-GitHub-Login: lontivero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
> @@ -58,12 +58,18 @@ stdenv.mkDerivation rec {
> [...]
> +    makeWrapper "$out/opt/${pname}/wassabeed" "$out/bin/${pname}-daemon" \
> +      --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
> +
> +    makeWrapper "$out/opt/${pname}/wcoordinator" "$out/bin/${pname}-coordinator" \
> +      --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
> +
> +    makeWrapper "$out/opt/${pname}/wbackend" "$out/bin/${pname}-backend" \
>        --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"

Done
