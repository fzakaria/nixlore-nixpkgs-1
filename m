From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Tue, 12 Nov 2024 20:13:48 +0000
Message-ID: <301416.rc1838714300@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.843b91a0eee0@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.843b91a0eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1838714300
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -1,122 +1,178 @@
> [...]
> -    lists.optionals (cudaVersionAtLeast "12.0") [ final.libnvjitlink.lib ]
> -  );
> +      brokenConditions = prevAttrs.brokenConditions // {
> +        "libnvjitlink missing (CUDA >= 12.0)" =
> +          !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink.lib != null));
> +        "libcusparse missing (CUDA >= 12.1)" =
> +          !(cudaAtLeast "12.1" -> (libcusparse != null && libcusparse.lib != null));
> +      };

Just noticed this leaks into the `.drv` file, affecting the hash
