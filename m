From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] customtkinter: build from source
Date: Sat, 10 Aug 2024 21:23:16 +0000
Message-ID: <333720.rc1712739073@nixpkgs.nixlore.dev>
In-Reply-To: <333720.patch.c9490230ad2a@nixpkgs.nixlore.dev>
References: <333720@nixpkgs.nixlore.dev> <333720.patch.c9490230ad2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333720#discussion_r1712739073
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -17,20 +18,24 @@ buildPythonPackage {
> [...]
>  
>    nativeBuildInputs = [
>      setuptools
> -    wheel
> +    tkinter
> +  ];
> +
> +  propagatedBuildInputs = [

and for runtime ones we use dependencies

```suggestion
  dependencies = [
```
