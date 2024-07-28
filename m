From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prox-tv: drop nose dependency
Date: Sun, 28 Jul 2024 22:07:34 +0000
Message-ID: <330699.rc1694345696@nixpkgs.nixlore.dev>
In-Reply-To: <330699.patch.10c865e804c8@nixpkgs.nixlore.dev>
References: <330699@nixpkgs.nixlore.dev> <330699.patch.10c865e804c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330699#discussion_r1694345696
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
> @@ -22,27 +23,26 @@ buildPythonPackage {
> [...]
>  
> +  propagatedNativeBuildInputs = [ cffi ];
> +
>    enableParallelBuilding = true;
>  
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [ "test_tvp_1d" ] ++ lib.optional stdenv.isDarwin [ "test_tv2_1d" ];

```suggestion
  disabledTests = [ "test_tvp_1d" ] ++ lib.optionals stdenv.isDarwin [ "test_tv2_1d" ];
```
