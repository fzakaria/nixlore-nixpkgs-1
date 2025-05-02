From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add script to sweep for unused overrides
Date: Fri, 02 May 2025 12:57:07 +0000
Message-ID: <384591.rc2071574792@nixpkgs.nixlore.dev>
In-Reply-To: <384591.patch.301d4c6b46b1@nixpkgs.nixlore.dev>
References: <384591@nixpkgs.nixlore.dev> <384591.patch.301d4c6b46b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384591#discussion_r2071574792
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/sweep-packages.nix b/maintainers/scripts/haskell/sweep-packages.nix
> @@ -0,0 +1,83 @@
> +# Utils for sweeping through packages based on some property discoverable at eval time
> +# Useful for narrowing down package candidates on which to test some build time property
> +#
> +# Example 1: finding packages with patches that no longer apply

Arguably, here the better approach is to build `srcOnly pkg` and see whether it fails which is much cheaper.
