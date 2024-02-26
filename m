From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Mon, 26 Feb 2024 22:05:30 +0000
Message-ID: <290513.rc1503367458@nixpkgs.nixlore.dev>
In-Reply-To: <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1503367458
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +runHook postBuild
> +'';
> +
> +  installPhase = ''
> +runHook preInstall
> +make prefix=$out install
> +runHook postInstall
> +'';

```suggestion
  buildPhase = ''
    runHook preBuild
    make prefix=$out all
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    make prefix=$out install
    runHook postInstall
  '';
```
