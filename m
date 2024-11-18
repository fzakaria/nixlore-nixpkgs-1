From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 14:29:35 +0000
Message-ID: <356882.rc1846686381@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846672946@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846672946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846686381
X-GitHub-Login: ambroisie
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

As in, I don't know  which one is preferred in `python-modules` for such cases.
