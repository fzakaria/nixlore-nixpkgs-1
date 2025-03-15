From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 21:45:52 +0000
Message-ID: <367695.rc1997339936@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1981429123@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1981429123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997339936
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rocm-merged-llvm
> +  ];
> +  checkPhase = ''
> +    if [ ! -d "$out/${python.sitePackages}/ck4inductor" ]; then
> +      echo "ck4inductor isn't at the expected location in $out/${python.sitePackages}/ck4inductor"
> +      exit 1
> +    fi
> +  '';

When trying to use torch + ck4inductor the ROCm LLVM needs to be on path, the places that would need patched to work around that would be in torch.
Torch has very frequent churn so maintaining patches can be very annoying.
The way I'd expect this to be used is in a dev shell that has both torch and ck4inductor present and uses torch flags to ask it to use ck as an inductor backend.
Removing this and assuming whoever's using it knows to have this available in the shell would work too?
