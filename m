From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Fri, 07 Feb 2025 14:15:39 +0000
Message-ID: <377439.rc1946594094@nixpkgs.nixlore.dev>
In-Reply-To: <377439.rc1943241916@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.rc1943241916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1946594094
X-GitHub-Login: proux01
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

I still think it is useful to get easy access to rocq-core.

In any case, I think we should merge this rapidly, so as to be able to test things in CIs during the RC period (we still can't test compilation without coq compat shim yet). We can still improve the little details later.
