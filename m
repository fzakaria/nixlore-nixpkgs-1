From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Sun, 03 Mar 2024 13:46:22 +0000
Message-ID: <292996.rc1510278922@nixpkgs.nixlore.dev>
In-Reply-To: <292996.patch.c540b19133c0@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev> <292996.patch.c540b19133c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996#discussion_r1510278922
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -111,6 +112,11 @@ buildPythonPackage rec {
>      # Use our linker flags
>      substituteInPlace python/triton/common/build.py \
>        --replace '${oldStr}' '${newStr}'
> +    # triton/common/build.py will be called both on build, and sometimes in runtime. This is cursed.
> +    substituteInPlace python/triton/common/build.py \
> +      --replace 'os.getenv("TRITON_LIBCUDA_PATH")' '"${cudaPackages.cuda_cudart}/lib"'
> +    substituteInPlace python/triton/common/build.py \
> +      --replace 'os.environ.get("CC")' '"${cudaPackages.backendStdenv.cc}/bin/cc"'

I would suggest making this (and the above) something like `os.environ.get("CC", default=${...})`. I would also suggest upstream to make this `TRITON_CC` instead of `CC`, to avoid unintentionally changing the compiler
