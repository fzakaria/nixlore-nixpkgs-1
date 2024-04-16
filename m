From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 15:00:28 +0000
Message-ID: <304332.rc1567517767@nixpkgs.nixlore.dev>
In-Reply-To: <304332.patch.25393e66ca15@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev> <304332.patch.25393e66ca15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#discussion_r1567517767
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/all-attributes-eval-shard.nix b/pkgs/test/eval/all-attributes-eval-shard.nix
> @@ -0,0 +1,59 @@
> +# Runs in sandbox for all-attributes.nix's derivations.
> +# Evaluate an interval of Nixpkgs attribute paths, returning the out paths
> +{ attrPaths, path, shardCount, shardIndex }:
> +
> +let
> +  pkgs = import path {
> +    system = "x86_64-linux";

This should be a parameter, not everything evals the same on every platform.
