From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Tue, 11 Feb 2025 19:44:37 +0000
Message-ID: <381237.rc1951493568@nixpkgs.nixlore.dev>
In-Reply-To: <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev> <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#discussion_r1951493568
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
> @@ -5,50 +5,37 @@
> [...]
>    ];
> 
> -  postPatch = ''
> -    patch -d $cargoDepsCopy/libmimalloc-sys-0.1.24/c_src/mimalloc \
> -      -p1 < ${mimallocPatch}
> -  '';
> -
>    passthru.tests.version = testers.testVersion { package = difftastic; };

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/difft";
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
