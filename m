From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Sun, 07 Apr 2024 16:24:53 +0000
Message-ID: <301416.rc1555005697@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552480630@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552480630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1555005697
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh
> @@ -0,0 +1,78 @@
> [...]
> +
> +# Guard against calling the hook at the wrong time.
> +markForCUDAToolkit_ROOTGuard || return 0
> +
> +# Make a copy of the current offsets, so that we can use them in information messages; this is necessary because the
> +# offsets are not consistently available in the environment during various phases of the build.
> +declare -g snapshotHostOffset="${hostOffset:?}"
> +declare -g snapshotTargetOffset="${targetOffset:?}"

Yes, this was a bad copy-paste. The global flag (`-g`) is only necessary if you want to introduce a variable into the global scope from within a function body. Since these are declared outside of a function, they're already in the global scope :l
Will be resolved in latest.
