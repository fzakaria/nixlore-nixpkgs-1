From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 06:57:30 +0000
Message-ID: <363992.rc4374672050@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4374672050
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +      pname = "zen-browser-ffprefs";
> +      inherit (finalAttrs) version src cargoRoot;
> +      hash = "sha256-DZMwxeulQiIiSATU0MoyqiUMA0USZq6umhkr67hZH1Q=";
> +    };
> +    cargoRoot = "tools/ffprefs";
> +
> +    # Requires surfer deps still because surfer is still in package.json
> +    postPatch = ''

blocking: `buildNpmPackage` forwards this `postPatch` hook to `fetchNpmDeps`, but does not forward the `postUnpack` hook that extracts firefox. this causes dependency fetching to apply firefox patches without the required engine source tree.

testing with uncached npm dependencies reproduced a failure applying the .prettierignore patch. an existing dependency cache can hide this.

could we move the engine patching into the source preparation buildPhase, before `npm run import`, or otherwise exclude it from the dependency fetcher? either approach would address the failure.
