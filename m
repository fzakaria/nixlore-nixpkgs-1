From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrently: move out of nodePackages
Date: Mon, 05 Aug 2024 13:41:47 +0000
Message-ID: <332449.rc1704142156@nixpkgs.nixlore.dev>
In-Reply-To: <332449.patch.0fc333766680@nixpkgs.nixlore.dev>
References: <332449@nixpkgs.nixlore.dev> <332449.patch.0fc333766680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332449#discussion_r1704142156
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concurrently/package.nix b/pkgs/by-name/co/concurrently/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin" "$out/lib/concurrently"
> +    cp -r dist node_modules "$out/lib/concurrently"
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/concurrently" \
> +      --append-flags "$out/lib/concurrently/dist/bin/concurrently.js"

Should this be `--add-flags` instead of `--append-flags`? I think as is, this will send any flags used when running this to `node`, not to the `concurrently` script
