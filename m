From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 13:06:58 +0000
Message-ID: <290715.rc1590310825@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590280177@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590280177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590310825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      } ./pnpm-config-hook.sh;
> +
> +    __functor = self: self.fetchPnpmDeps;
> +  };
> +in {
> +  fetchPnpmDeps_6_0 = mkFetchPnpmDeps "6_0";
> +  fetchPnpmDeps_7_0 = mkFetchPnpmDeps "7_0";
> +}

> Yes, I was actually torn on this because I feel like it is more readable this way, but I guess the following Nix expression is also straighforward:
> 
> ```nix
> mapAttrs' (version: _: nameValuePair "fetchPnpmDeps_${version}" (mkFetchPnpmDeps version)) pnpms
> ```

Very nit :). I personally prefer this, as it is generalizing. You also inherit `fetchPnpmDeps_..` attributes in `all-packages.nix`, so it helps a bit to understand. You could also give a comment near this line.
