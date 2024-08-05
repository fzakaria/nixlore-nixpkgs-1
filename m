From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrently: move out of nodePackages
Date: Mon, 05 Aug 2024 14:26:31 +0000
Message-ID: <332449.rc1704207421@nixpkgs.nixlore.dev>
In-Reply-To: <332449.rc1704142156@nixpkgs.nixlore.dev>
References: <332449@nixpkgs.nixlore.dev> <332449.rc1704142156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332449#discussion_r1704207421
X-GitHub-Login: dotlambda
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

You're absolutely right.
