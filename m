From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 13 Aug 2024 07:27:53 +0000
Message-ID: <334269.rc1714806584@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1714806584
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -85,7 +86,11 @@ assert (hash == null) -> (src != null);
>    stateDir,
>    storeDir,
>  }:
> -assert lib.assertMsg (docCargoHash != null || docCargoLock != null) "Either `lix-doc`'s cargoHash using `docCargoHash` or `lix-doc`'s `cargoLock.lockFile` using `docCargoLock` must be set!";
> +assert lib.assertMsg (docCargoHash != null || docCargoLock != null)
> +  "Either `lix-doc`'s cargoHash using `docCargoHash` or `lix-doc`'s `cargoLock.lockFile` using `docCargoLock` must be set!";
> +let
> +  isLegacyParser = builtins.compareVersions version "2.91" < 0;

```suggestion
  isLegacyParser = lib.versionOlder version "2.91";
```
