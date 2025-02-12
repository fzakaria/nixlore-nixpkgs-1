From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xnec2c: clean up and improve
Date: Wed, 12 Feb 2025 08:34:06 +0000
Message-ID: <381218.rc1952198665@nixpkgs.nixlore.dev>
In-Reply-To: <381218.patch.ceb84ba454f3@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev> <381218.patch.ceb84ba454f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218#discussion_r1952198665
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
> @@ -34,15 +35,25 @@ stdenv.mkDerivation rec {
>      lapack
>    ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script {

```suggestion
  passthru.updateScript = nix-update-script { };
```

If you use fetchFromGitHub, the update script will just work without any extra args.
