From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: init at unstable-2023-12-08
Date: Sun, 10 Dec 2023 23:57:22 +0000
Message-ID: <273386.rc1421843777@nixpkgs.nixlore.dev>
In-Reply-To: <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
References: <273386@nixpkgs.nixlore.dev> <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273386#discussion_r1421843777
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-QIPdF+/dMUEVcz5j9o+wQ4dnw2yWwz7slnLdMNETkGs=";
> +  };
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xdg-terminal-exec $out/bin
> +  '';

https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
> When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp xdg-terminal-exec $out/bin

    runHook postInstall
  '';
```
