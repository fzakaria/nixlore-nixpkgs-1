From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Tue, 02 Sep 2025 18:02:57 +0000
Message-ID: <400941.rc2316800834@nixpkgs.nixlore.dev>
In-Reply-To: <400941.rc2316682972@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.rc2316682972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2316800834
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +  # Apple dependencies
> +  cctools,
> +  # Allow to independently override the jdks used to build and run respectively
> +  jdk_headless,
> +  # Toggle for hacks for running bazel under buildBazelPackage:
> +  # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
> +  # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
> +  version ? "8.2.1",

Whoops, that's from bazel_7 about enableNixHacks, for bazel_8 didn't yet need to add such parameter but comment remained, will cleanup
