From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 12:14:28 +0000
Message-ID: <363992.rc4377072497@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc4374672050@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc4374672050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4377072497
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

i should have made my comment clearer. patching does naturally belong in `patchPhase`. moving it to `buildPhase` was only a suggested workaround.

the actual blocking issue is that `buildNpmPackage` also forwards this postPatch to the separate `fetchNpmDeps` derivation, but doesn't forward the `postUnpack` that extracts FF. this means the dependency fetch runs the engine patches without the ff source available.

keeping the hook here and excluding the engine patching from `npmDeps` would address this too. i'm asking for the dependency build failure to be fixed, i don't personally have a preference which approach we end up using.

hope this clears it up.
