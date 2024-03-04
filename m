From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Mon, 04 Mar 2024 10:38:43 +0000
Message-ID: <292996.rc1510950830@nixpkgs.nixlore.dev>
In-Reply-To: <292996.rc1510278597@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev> <292996.rc1510278597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996#discussion_r1510950830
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

Well we should open an issue asking for a more fine-grained support. Note they do not use the variable on `master` any more, but use `whereis` which is also platform-specific: https://github.com/feihugis/triton/blob/a9d1935e795cf28aa3c3be8ac5c14723e6805de5/python/triton/compiler.py#L1354-L1357
