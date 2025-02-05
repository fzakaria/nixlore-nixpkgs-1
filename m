From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 05 Feb 2025 16:03:45 +0000
Message-ID: <377439.rc1943241916@nixpkgs.nixlore.dev>
In-Reply-To: <377439.patch.4a7a2bb756bf@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.patch.4a7a2bb756bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1943241916
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
> @@ -0,0 +1,57 @@
> [...]
> +    self.filterPackages (! rocq-core.dontFilter or false);
> +
> +  rocq-core_9_0  = mkRocq "9.0+rc1";
> +
> +  rocqPackages_9_0 = mkRocqPackages rocq-core_9_0;
> +
> +  rocqPackages = recurseIntoAttrs rocqPackages_9_0;
> +  rocq-core = rocqPackages.rocq-core;

While I'm OK with only creating `rocq-core` in this PR and keeping `rocq-prover` for later, I don't think that we should expose at the top level a package with the name `rocq-core`. It should probably only be made available as `rocqPackages.rocq-core`. In the future, when we introduce a `rocq-prover` package, we can make this one available at top level.
