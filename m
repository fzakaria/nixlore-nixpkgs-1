From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pywal16: 3.6.0 -> 3.7.2; add {manpage,optional-dependencies,updateScript}
Date: Wed, 11 Dec 2024 09:41:42 +0000
Message-ID: <359741.rc1879719442@nixpkgs.nixlore.dev>
In-Reply-To: <359741.patch.e2317b109f26@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev> <359741.patch.e2317b109f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741#discussion_r1879719442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
> @@ -3,33 +3,56 @@
> [...]
> +  build-system = [ python3.pkgs.setuptools ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
>  
>    nativeCheckInputs = [
>      python3.pkgs.pytestCheckHook
>      imagemagick
>    ];

```suggestion
    imagemagick
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/wal";
  versionCheckProgramArg = [ "-v" ];
```
