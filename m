From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind-lang: init at 0.1.0.0-unstable-2024-12-09
Date: Mon, 17 Mar 2025 22:46:05 +0000
Message-ID: <371934.rc1999781736@nixpkgs.nixlore.dev>
In-Reply-To: <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev> <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934#discussion_r1999781736
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind-lang/package.nix b/pkgs/by-name/ki/kind-lang/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  haskellPackages = haskell.packages.${ghcVersion};
> +
> +  # TODO: passthru.updateScript = ./update.sh;
> +  # cabal2nix https://github.com/higherorderco/kind.git > derivation.nix
> +  # nixfmt derivation.nix
> +
> +  overrides = rec {
> +    version = version + "-" + "unstable-2024-12-09";

```suggestion
  overrides = {
    version = "${raw-pkg.version}-unstable-2024-12-09";
```
