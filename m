From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 18:53:42 +0000
Message-ID: <423686.rc2267701655@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252556148@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252556148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267701655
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

I still don’t see why the extra nesting is needed here. In Nix builds, $out is already a unique, hash-isolated store path (e.g., /nix/store/\<hash\>-turborepo-remote-cache-1.0). There’s no risk of file collisions between separate derivations — each package has its own $out.

The only potential collision point across packages is if they both expose a binary with the same name in $out/bin, which isn’t affected by whether other files are placed directly under $out or nested in a subdirectory.

Unless we expect this package to be merged into a non-hash-isolated directory outside the store (which would be unusual for Nixpkgs), I think the current structure is fine and avoids adding an extra layer of directories without functional benefit. Could you clarify the specific scenario where nesting under $out/lib/turborepo-remote-cache would prevent a collision that the store isolation doesn’t already handle?
