From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:38:06 +0000
Message-ID: <317646.rc1629562667@nixpkgs.nixlore.dev>
In-Reply-To: <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629562667
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -115,6 +117,9 @@ stdenv.mkDerivation ({
>      patchShebangs make
>  
>      ${postPatch}
> +  '' + optionalString patchShell ''

```suggestion
  '' + optionalString (lib.versionOlder "25" version) ''
```
I think you should test version here replacing `patchShell`. using `lib.versionOlder`. Does it make sense?
