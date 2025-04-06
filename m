From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Sun, 06 Apr 2025 13:24:42 +0000
Message-ID: <395909.rc2030151793@nixpkgs.nixlore.dev>
In-Reply-To: <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2030151793
X-GitHub-Login: Prince213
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

Try to use a loop to avoid repeating many times.
