From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 13 Aug 2024 07:29:27 +0000
Message-ID: <334269.rc1714808834@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1714808834
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -33,6 +33,9 @@ let
>          requiredSystemFeatures = [ ];
>        };
> 
> +  # Since Lix 2.91 does not use boost coroutines, it does not need boehmgc patches either.
> +  needsBoehmgcPatches = version: builtins.compareVersions version "2.91" < 0;

```suggestion
  needsBoehmgcPatches = version: lib.versionOlder version "2.91";
```
