From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Wed, 12 Feb 2025 00:36:39 +0000
Message-ID: <381198.rc1951799381@nixpkgs.nixlore.dev>
In-Reply-To: <381198.patch.3a142c5ca1af@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev> <381198.patch.3a142c5ca1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198#discussion_r1951799381
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  fetchFromGitHub,
> +  installShellFiles,
> +
> +  enableWasmEval ? false,
> +}:
> +
> +assert
> +  enableWasmEval && stdenv.hostPlatform.isDarwin

Any reason not to put this conditional in meta.broken instead of a separate assert?
