From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-branch: init at 0-unstable-2023-12-06
Date: Sat, 07 Jun 2025 22:41:52 +0000
Message-ID: <413186.rc2134191591@nixpkgs.nixlore.dev>
In-Reply-To: <413186.patch.bfac20634dff@nixpkgs.nixlore.dev>
References: <413186@nixpkgs.nixlore.dev> <413186.patch.bfac20634dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413186#discussion_r2134191591
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-branch/package.nix b/pkgs/by-name/gh/gh-branch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  propagatedBuildInput = with pkgs; [
> +    fzf
> +    gh
> +  ];
> +
> +  installPhase = ''install -Dm755 $src/gh-branch $out/bin/gh-branch'';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 $src/gh-branch $out/bin/gh-branch

    runHook postInstall
  '';
```
