From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Tue, 12 Aug 2025 23:00:14 +0000
Message-ID: <423686.rc2271511588@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252556148@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252556148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2271511588
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mv dist $out/dist
> +    mv node_modules $out/node_modules
> +    cp package.json $out
> +    # Create wrapper script
> +    makeWrapper ${nodejs-slim_22}/bin/node $out/bin/turborepo-remote-cache \
> +      --add-flags "$out/dist/index.js" \
> +      --set NODE_PATH "$out/node_modules"
> +    runHook postInstall

I’ve updated the install phase so that all runtime files are under $out/lib/turborepo-remote-cache/ and only the wrapper is in $out/bin. That avoids profile merge collisions like the vencord example while keeping the binary name stable. Changes are pushed.
