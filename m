From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Sat, 15 Jun 2024 18:50:33 +0000
Message-ID: <318440.rc1641392473@nixpkgs.nixlore.dev>
In-Reply-To: <318440@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#discussion_r1641392473
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysvol/package.nix b/pkgs/by-name/sy/sysvol/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  # populate version info used by `sysvol -v`:
> +  configurePhase = ''
> +    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}"' >> src/git_info.hpp
> +    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp

```suggestion
    runHook preConfigure

    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}"' >> src/git_info.hpp
    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
    
    runHook postConfigure
```
