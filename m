From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Sat, 16 Mar 2024 15:05:49 +0000
Message-ID: <295374.rc1527186158@nixpkgs.nixlore.dev>
In-Reply-To: <295374.patch.c02fcc946a17@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev> <295374.patch.c02fcc946a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#discussion_r1527186158
X-GitHub-Login: fricklerhandwerk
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

Pulling these things apart makes it harder to get an overview. I don't think `rec` per se is bad if used judiciously, and can in fact greatly improve clarity in certain cases. That ["best practice" recommendation](https://nix.dev/guides/best-practices#recursive-attribute-set-rec) is an oversimplification and needs more work.

Also arguably this change is out of scope of merely exposing the origin of symbols.
