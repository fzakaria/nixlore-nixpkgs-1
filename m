From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Tue, 28 Oct 2025 22:20:48 +0000
Message-ID: <303209.rc2471214882@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825931432@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825931432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2471214882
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

@SuperSandro2000 I've updated to v11.1.17 and rebased my branch from the latest `master`. Regarding the test patches, my June response still applies. Happy to discuss if you have concerns about the separation approach.
