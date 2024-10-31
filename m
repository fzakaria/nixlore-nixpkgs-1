From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimath: init at 1.0.20240905
Date: Thu, 31 Oct 2024 09:04:29 +0000
Message-ID: <342822.rc1824111019@nixpkgs.nixlore.dev>
In-Reply-To: <342822.patch.1ce786273add@nixpkgs.nixlore.dev>
References: <342822@nixpkgs.nixlore.dev> <342822.patch.1ce786273add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342822#discussion_r1824111019
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimath/package.nix b/pkgs/by-name/ni/niimath/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  cmakeFlags = [ "-DZLIB_IMPLEMENTATION=System" ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    PATH=bin:$PATH ../niimath_tests/canonical_test.sh
> +  '';
> +  checkInputs = [ coreutils ];

```suggestion
  nativeCheckInputs = [ coreutils ];
```
