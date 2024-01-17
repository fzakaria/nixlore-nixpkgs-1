From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfft: init at 1.0.8-alpha; pnfft: init at 1.0.7-alpha
Date: Wed, 17 Jan 2024 10:23:06 +0000
Message-ID: <280309.rc1455173977@nixpkgs.nixlore.dev>
In-Reply-To: <280309.patch.08a19db87f7f@nixpkgs.nixlore.dev>
References: <280309@nixpkgs.nixlore.dev> <280309.patch.08a19db87f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280309#discussion_r1455173977
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pfft/package.nix b/pkgs/by-name/pf/pfft/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    bash bootstrap.sh
> +  '';
> +
> +  configureFlags = [
> +    "--enable-portable-binary"
> +  ] ++ lib.optional (precision != "double") "--enable-${precision}";
> +
> +  buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];

```suggestion
  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
```
