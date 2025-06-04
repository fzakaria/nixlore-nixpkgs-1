From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Wed, 04 Jun 2025 15:47:58 +0000
Message-ID: <303209.rc2126929816@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825931432@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825931432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2126929816
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/tests.nix b/pkgs/by-name/te/terminusdb/tests.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  sourceRoot = "${terminusdb.src.name}/tests";
> +
> +  npmDepsHash = "sha256-NPrslLiCw5STAgnFE8mNEh7TYd68Z6L+4YnPQOqG2TQ=";
> +
> +  postPatch = ''
> +    # Use `terminusdb` from PATH instead of './terminusdb.sh' wrapper script
> +    find . -type f -iname "*.js" -exec sed -i 's|./terminusdb.sh|terminusdb|g' {} \;

These patches only apply to the `tests` folder. The integration tests are written in JavaScript with Mocha and are separate to the normal package. I tried out including the patches in the `postFetch` of the `src`, and could e.g. include the `tests` directory in the nomal package's `$out`, but I think it's simplest to separate concerns and have them in `tests.nix`.
