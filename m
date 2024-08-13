From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchPypiLegacy: pass NETRC via impureEnvVars if inPureEval
Date: Tue, 13 Aug 2024 23:59:48 +0000
Message-ID: <334059.rc1716122302@nixpkgs.nixlore.dev>
In-Reply-To: <334059.rc1715324195@nixpkgs.nixlore.dev>
References: <334059@nixpkgs.nixlore.dev> <334059.rc1715324195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334059#discussion_r1716122302
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -18,28 +33,31 @@
> [...]
> +      outputHashMode = "flat";
> +      # if hash is empty select a default algo to let nix propose the actual hash.
> +      outputHashAlgo = if hash == "" then "sha256" else null;
> +      outputHash = hash;
> +      NETRC = netrc_file;
> +    }
> +    // optionalAttrs (name != null) { inherit name; }
> +    // optionalAttrs (!inPureEvalMode) { NETRC = netrc_file; }

That was a bug that was already present in the original commit https://github.com/nix-community/poetry2nix/commit/f625ae2e51ec04a648e8108700f63864e0029db4.

We shouldn't add `NETRC` when in pure eval because it originates from `builtins.nixPath` which isn't available in pure eval.
