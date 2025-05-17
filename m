From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 17 May 2025 04:43:56 +0000
Message-ID: <313013.rc2093906135@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r2093906135
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cmake
> +    installShellFiles
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin {N64Recomp,RSPRecomp}

Can we expose `RecompModTool` in this derivation? That way if someone wants to build a mod using nix they can use the upstream nix package.

EDIT: Not sure if it existed yet at the time this PR was created but ran into this when getting into n64recomp modding.
```suggestion
    installBin {N64Recomp,RSPRecomp,RecompModTool}
```
