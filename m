From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlmerlin-mlx: init at 0.9
Date: Fri, 03 Jan 2025 13:44:13 +0000
Message-ID: <370601.rc1901798578@nixpkgs.nixlore.dev>
In-Reply-To: <370601.patch.e3639d2899b4@nixpkgs.nixlore.dev>
References: <370601@nixpkgs.nixlore.dev> <370601.patch.e3639d2899b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370601#discussion_r1901798578
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Merlin support for MLX OCaml dialect";
> +    homepage = "https://github.com/ocaml-mlx/mlx";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.Denommus ];
> +  };

```suggestion
    mainProgram = "ocamlmerlin-mlx";
  };
```

Would you set the `meta.mainProgram` property? [ref](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#:~:text=meta.mainProgram%20must%20be%20set%20to%20the%20name%20of%20the%20executable%20which%20facilitates%20the%20primary%20function%20or%20purpose%20of%20the%20package%2C%20if%20there%20is%20such%20an%20executable%20in%20%24bin/bin/%20(or%20%24out/bin/%2C%20if%20there%20is%20no%20%22bin%22%20output).)
