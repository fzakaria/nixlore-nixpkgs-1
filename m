From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 19 Mar 2024 20:26:18 +0000
Message-ID: <287846.rc1531058489@nixpkgs.nixlore.dev>
In-Reply-To: <287846.patch.d6ff35d61585@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.patch.d6ff35d61585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1531058489
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --replace "  spirv-mesa3d-" "" \
> +      --replace "  spirv64-mesa3d-" "" \
> +      --replace "NOT \''${t} MATCHES" \
> +        "NOT \''${ARCH} STREQUAL \"clspv\" AND NOT \''${ARCH} STREQUAL \"clspv64\" AND NOT \''${t} MATCHES"
> +  '';
> +
> +  checkTargets = [ ];
> +  isBroken = true; # ROCm 5.7.0 doesn't have IR/AttributeMask.h yet...?

Should this still be marked as broken?
