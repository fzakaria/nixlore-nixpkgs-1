From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pageedit: 2.4.0 -> 2.5.0
Date: Mon, 26 May 2025 02:26:31 +0000
Message-ID: <410971.rc2106413911@nixpkgs.nixlore.dev>
In-Reply-To: <410971.patch.3b3c59b98435@nixpkgs.nixlore.dev>
References: <410971@nixpkgs.nixlore.dev> <410971.patch.3b3c59b98435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410971#discussion_r2106413911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pageedit/package.nix b/pkgs/by-name/pa/pageedit/package.nix
> @@ -3,30 +3,27 @@
> [...]
> +  nativeBuildInputs = with qt6Packages; [
>      cmake
>      wrapQtAppsHook
>      qttools
>    ];
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with qt6Packages; [

Shouldn't this be
```suggestion
  buildInputs = with qt6Packages; [
```
?
