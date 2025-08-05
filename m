From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 05 Aug 2025 19:29:26 +0000
Message-ID: <418848.rc2255157119@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2255157119
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitfocus-companion";
> +  version = "4.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "bitfocus";
> +    repo = "companion";
> +    tag = "v${finalAttrs.version}";

Use `rec` and see https://github.com/NixOS/nixpkgs/issues/310373

This won't work when someone overrides `version` e.g. like this:
```nix
bitfocus-companion.overrideAttrs (prev: {
  version = prev.version + "-patched";
  patches = (prev.patches or []) ++ [ ./my-patch.patch ];
})
```

Nix won't rebuild a fixed-output derivation if the hash is same, even if an attribute like `version` changes. If the derivation does get rebuilt, it'll error due to a hash mismatch.
