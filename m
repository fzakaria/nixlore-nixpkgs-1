From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Full treewide Nix format and enforcement [skip treewide]
Date: Tue, 01 Apr 2025 17:41:40 +0000
Message-ID: <380990.rc2023384866@nixpkgs.nixlore.dev>
In-Reply-To: <380990.patch.927521a6ace1@nixpkgs.nixlore.dev>
References: <380990@nixpkgs.nixlore.dev> <380990.patch.927521a6ace1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990#discussion_r2023384866
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -21,9 +21,42 @@ let
> [...]
> +
> +  fmt =
> +    let
> +      treefmtNixSrc = fetchTarball {
> +        # Master at 2025-02-12
> +        url = "https://github.com/numtide/treefmt-nix/archive/4f09b473c936d41582dd744e19f34ec27592c5fd.tar.gz";
> +        sha256 = "051vh6raskrxw5k6jncm8zbk9fhbzgm1gxpq9gm5xw1b6wgbgcna";
> +      };

Now we have `treefmt.withConfig` and/or `nixfmt-tree` I don't think we need this dependency on treefmt-nix.

Or maybe `config.build.devShell` is doing something important, that adding `treefmt.withConfig {}` to a shell wouldn't do?

(This is minor enough to delay for another PR, especially given how late my comment is)
