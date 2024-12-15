From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cplex: meta.mainProgram, desktop entry, fix oplide GUI, misc fixes
Date: Sun, 15 Dec 2024 19:16:44 +0000
Message-ID: <361105.rc1885815667@nixpkgs.nixlore.dev>
In-Reply-To: <361105.patch.e7db63fb2c11@nixpkgs.nixlore.dev>
References: <361105@nixpkgs.nixlore.dev> <361105.patch.e7db63fb2c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361105#discussion_r1885815667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -26,51 +26,97 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildPhase = ''
> +    runHook preBuild
> +
>       export JAVA_TOOL_OPTIONS=-Djdk.util.zip.disableZip64ExtraFieldValidation=true
> -     sh $name LAX_VM ${openjdk}/bin/java -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
> -  '';
> +    sh $name LAX_VM "$(command -v java)" -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out

Uhm, why `command -v` and not just this?

```suggestion
    sh $name LAX_VM java -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
```

If command -v can find it, it should be in PATH, right?
