From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: use the addr2line from nix
Date: Mon, 16 Jun 2025 01:25:38 +0000
Message-ID: <417110.rc2148906552@nixpkgs.nixlore.dev>
In-Reply-To: <417110.patch.c862093d0de5@nixpkgs.nixlore.dev>
References: <417110@nixpkgs.nixlore.dev> <417110.patch.c862093d0de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417110#discussion_r2148906552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -331,6 +332,10 @@ buildPythonPackage rec {
>        # flag from cmakeFlags doesn't work, not clear why
>        # setting it at the top of NNPACK's own CMakeLists does
>        sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
> +
> +      # Ensure that torch profiler unwind uses addr2line from nix
> +      substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
> +        --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${binutils}/bin/addr2line"'

```suggestion
        --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
```
