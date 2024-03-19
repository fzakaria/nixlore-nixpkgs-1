From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Tue, 19 Mar 2024 20:20:31 +0000
Message-ID: <295374.rc1531050733@nixpkgs.nixlore.dev>
In-Reply-To: <295374.rc1527186158@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev> <295374.rc1527186158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#discussion_r1531050733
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

I've removed the commit that did this from this PR.
