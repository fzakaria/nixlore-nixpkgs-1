From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Mon, 25 Mar 2024 12:40:54 +0000
Message-ID: <296284.rc1537529602@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1537529602
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/llvm/default.nix b/pkgs/development/compilers/llvm/18/llvm/default.nix
> @@ -0,0 +1,435 @@
> [...]
> +    # However these functions are glibc specific so the test fails:
> +    #   - https://www.gnu.org/software/gnulib/manual/html_node/roundevenf.html
> +    #   - https://www.gnu.org/software/gnulib/manual/html_node/roundeven.html
> +    #
> +    substituteInPlace test/ExecutionEngine/Interpreter/intrinsics.ll \
> +      --replace "%roundeven32 = call float @llvm.roundeven.f32(float 0.000000e+00)" "" \
> +      --replace "%roundeven64 = call double @llvm.roundeven.f64(double 0.000000e+00)" ""
> +  '' + optionalString (stdenv.isDarwin && stdenv.hostPlatform.isx86) ''

```suggestion

    # fails when run in sandbox
    substituteInPlace unittests/Support/VirtualFileSystemTest.cpp \
      --replace "PhysicalFileSystemWorkingDirFailure" "DISABLED_PhysicalFileSystemWorkingDirFailure"
  '' + optionalString (stdenv.isDarwin && stdenv.hostPlatform.isx86) ''
```

disable a test that fails on darwin when run in the sandbox
