From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bump-my-version: init at 1.0.2
Date: Sat, 22 Mar 2025 10:13:01 +0000
Message-ID: <392040.rc2008739956@nixpkgs.nixlore.dev>
In-Reply-To: <392040.r2707996144@nixpkgs.nixlore.dev>
References: <392040@nixpkgs.nixlore.dev> <392040.r2707996144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392040#discussion_r2008739956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1183,6 +1183,8 @@ with pkgs;
>  
>    bump2version = with python3Packages; toPythonApplication bump2version;
>  
> +  bump-my-version = with python3Packages; toPythonApplication bump-my-version;
> +

```suggestion
```
Is this software both a python library (`import bump_my_version`) and a CLI application, or just an application?
In this case, move the derivation to `pkgs/by-name/bu/bump-my-version/package.nix` and use `buildPythonApplication` directly.
