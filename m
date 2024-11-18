From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 18:22:01 +0000
Message-ID: <356882.rc1847059721@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846672946@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846672946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1847059721
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atheris/default.nix b/pkgs/development/python-modules/atheris/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "Coverage-guided fuzzer for Python and Python extensions";
> +    homepage = "https://github.com/google/atheris";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    mainProgram = "atheris";
> +    platforms = lib.intersectLists python.meta.platforms llvmPackages.compiler-rt.meta.platforms;
> +    # https://github.com/google/atheris/issues/82
> +    broken = pythonAtLeast "3.12";

AFAICT `disabled` is for cases where upstream has a specified Python version requirement (e.g. `python3>=3.8`), but `broken` is for cases where upstream *intends* it to work for a version but it currently doesn't for any reason. In other words, `disabled` is for an intentional lack of support, while `broken` is more unintentional breakage.
