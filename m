From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Fri, 07 Feb 2025 15:12:33 +0000
Message-ID: <377439.rc1946688248@nixpkgs.nixlore.dev>
In-Reply-To: <377439.rc1943241916@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.rc1943241916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1946688248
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

My point is that `rocq-core` is a bit of a strange name for something at top level.
