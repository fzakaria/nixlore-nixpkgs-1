From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Make static linking possible
Date: Wed, 17 Apr 2024 18:30:43 +0000
Message-ID: <304772.rc1569294801@nixpkgs.nixlore.dev>
In-Reply-To: <304772.patch.f3dee8a2e201@nixpkgs.nixlore.dev>
References: <304772@nixpkgs.nixlore.dev> <304772.patch.f3dee8a2e201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304772#discussion_r1569294801
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -1,6 +1,6 @@
>  { stdenv, lib, buildPackages, fetchurl, fixDarwinDylibNames, testers }:
>  
> -{ version, hash, patches ? [], patchFlags ? [] }:
> +{ version, hash, patches ? [], patchFlags ? [], withStatic ? false }:

```suggestion
{ version, hash, patches ? [], patchFlags ? [], withStatic ? stdenv.hostPlatform.isStatic }:
```
