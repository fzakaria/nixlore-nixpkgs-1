From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tls-eio: init at 1.0.4, and remove incorrect optimization from mdx
Date: Wed, 11 Dec 2024 03:47:36 +0000
Message-ID: <364047.rc1879290098@nixpkgs.nixlore.dev>
In-Reply-To: <364047.patch.3035568c54e2@nixpkgs.nixlore.dev>
References: <364047@nixpkgs.nixlore.dev> <364047.patch.3035568c54e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364047#discussion_r1879290098
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    mdx.bin
> +  ];
> +  checkInputs = [
> +    crowbar
> +    eio_main
> +    mdx

```suggestion
    (mdx.override { inherit logs; })
```

Instead of the (controversial) first commit, you can simply locally override the `mdx` library to use the version of `logs` of your liking.
