From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbake: 1.2.4 -> 1.3.1; install completions
Date: Sat, 12 Jul 2025 14:36:04 +0000
Message-ID: <423878.rc2202698191@nixpkgs.nixlore.dev>
In-Reply-To: <423878.patch.560499df59a0@nixpkgs.nixlore.dev>
References: <423878@nixpkgs.nixlore.dev> <423878.patch.560499df59a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423878#discussion_r2202698191
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
> @@ -26,6 +28,13 @@ python3Packages.buildPythonApplication rec {
>      typer
>    ];
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
