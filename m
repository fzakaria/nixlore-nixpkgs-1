From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:25:30 +0000
Message-ID: <317646.rc1629535827@nixpkgs.nixlore.dev>
In-Reply-To: <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629535827
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -47,6 +48,7 @@
>  , odbcPackages ? [ unixODBC ]
>  , opensslPackage ? openssl
>  , wxPackages ? [ libGL libGLU wxGTK xorg.libX11 wrapGAppsHook3 ]
> +, patchShell ? true

```suggestion
```
Sorry, I did not mean this.
I don't think the user needs to tweak this. (So this kind of optionality doesn't make sense.)
I meant just to check for versions directly.

Something like:

> lib.versionOlder "25" version

Needs testing.
