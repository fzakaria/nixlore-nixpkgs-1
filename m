From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 20:45:16 +0000
Message-ID: <370878.rc1912533365@nixpkgs.nixlore.dev>
In-Reply-To: <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912533365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +    cp -r dist public node_modules .next prisma next.config.js mimes.json package.json $out/share/zipline
> +
> +    mkBin() {
> +      makeWrapper ${lib.getExe nodejs} "$out/bin/$1" \
> +        --chdir "$out/share/zipline" \
> +        --set NEXT_TELEMETRY_DISABLED 1 \
> +        --set FFMPEG_BIN ${lib.escapeShellArg (lib.getExe ffmpeg)} \

I don't think we need to escape anything here. The paths are all predictable with no characters that need escaping.
