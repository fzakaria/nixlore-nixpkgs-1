From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add wasm extension
Date: Fri, 18 Oct 2024 22:40:58 +0000
Message-ID: <349645.rc1807073265@nixpkgs.nixlore.dev>
In-Reply-To: <349645.patch.4167057b32b5@nixpkgs.nixlore.dev>
References: <349645@nixpkgs.nixlore.dev> <349645.patch.4167057b32b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349645#discussion_r1807073265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/wasm/default.nix b/pkgs/tools/security/ghidra/extensions/wasm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  # compile sleigh
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    pushd data
> +    ${ant}/bin/ant -f build.xml -Dghidra.install.dir=${ghidra}/lib/ghidra sleighCompile

```suggestion
    ant -f build.xml -Dghidra.install.dir=${ghidra}/lib/ghidra sleighCompile
```
ant should be added to nativeBuildInputs
