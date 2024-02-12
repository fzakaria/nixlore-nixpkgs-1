From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 12 Feb 2024 22:11:08 +0000
Message-ID: <288269.rc1486841975@nixpkgs.nixlore.dev>
In-Reply-To: <288269.patch.8b0990fb5860@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev> <288269.patch.8b0990fb5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#discussion_r1486841975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localai/package.nix b/pkgs/by-name/lo/localai/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  llama_cpp' = runCommand "llama_cpp_src" { } ''
> +    cp -r --no-preserve=mode,ownership ${llama_cpp} $out
> +    sed -i $out/CMakeLists.txt \
> +      -e 's;pkg_check_modules(DepBLAS REQUIRED openblas);pkg_check_modules(DepBLAS REQUIRED openblas64);'
> +  '';

Can we use `pkgs.substitute`?
