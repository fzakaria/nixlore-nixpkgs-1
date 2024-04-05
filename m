From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Fri, 05 Apr 2024 04:05:01 +0000
Message-ID: <301416.rc1552822164@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552478420@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552478420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1552822164
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix
> @@ -0,0 +1,7 @@
> +# Internal hook, used by cudatoolkit and cuda redist packages
> +# to accommodate automatic CUDAToolkit_ROOT construction
> +{ makeSetupHook }:
> +makeSetupHook {
> +  name = "mark-for-cudatoolkit-root";
> +  substitutions.logFromSetupHook = ../utilities/log-from-setup-hook.sh;

I had tried this as an earlier approach -- I frequently got errors about the log bash function not being found, and couldn't get it sourced correctly or reliably. I had also tried making it a derivation using the `writeShellApplication` builder and including it as a native dependency so I could call it as a program from within bash, but had the same issues.

The only reliable way I found to ensure it was in scope was to use a substitution and manually source it.
