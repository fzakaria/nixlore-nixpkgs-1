From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Sat, 16 Mar 2024 18:25:17 +0000
Message-ID: <295374.rc1527212542@nixpkgs.nixlore.dev>
In-Reply-To: <295374.rc1527186158@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev> <295374.rc1527186158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#discussion_r1527212542
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -1,14 +1,64 @@
> [...]
> +  isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
> +  isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
> +  isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];
> +
> +  isLinux        = { kernel = kernels.linux; };
> +  isSunOS        = { kernel = kernels.solaris; };
> +  isCygwin       = { kernel = kernels.windows; abi = cygnus; };
> +  isRedox        = { kernel = kernels.redox; };

I hear that. I find the exact semantics of `rec` really hard to articulate, but you're right that it's a separate-ish concern from `with`. Perhaps this is me suffering from the overeager schoolboy problem of trying to get the "extra" in.
