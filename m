From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmodman: init at 0.2.3
Date: Sat, 22 Mar 2025 18:39:38 +0000
Message-ID: <266887.rc2008834848@nixpkgs.nixlore.dev>
In-Reply-To: <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev> <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887#discussion_r2008834848
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dmodman";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "dandels";
> +    repo = pname;

```suggestion
    repo = "dmodman";
```

Re-using `pname` is an anti-pattern. It's not a rule that this must be the same - it's more of a coincidence, so they shouldn't share the same source.
