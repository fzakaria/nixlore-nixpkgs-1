From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: disable failing tests on darwin
Date: Sat, 11 Jan 2025 21:23:18 +0000
Message-ID: <372122.rc1912239693@nixpkgs.nixlore.dev>
In-Reply-To: <372122.patch.518299159339@nixpkgs.nixlore.dev>
References: <372122@nixpkgs.nixlore.dev> <372122.patch.518299159339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372122#discussion_r1912239693
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -106,14 +107,20 @@ buildPythonPackage rec {
> [...]
> +      # ValueError: Checkpoint path should be absolute
> +      "test_overwrite_checkpoints0"
> +      # Fixed in more recent versions of jax: https://github.com/google/flax/issues/4211
> +      # TODO: Re-enable when jax>0.4.28 will be available in nixpkgs
> +      "test_vmap_and_cond_passthrough" # ValueError: vmap has mapped output but out_axes is None
> +      "test_vmap_and_cond_passthrough_error" # AssertionError: "at vmap.*'broadcast'.*got axis spec ...
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
