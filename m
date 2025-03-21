From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: 3.5.21 -> 3.5.22, add update script
Date: Fri, 21 Mar 2025 20:52:31 +0000
Message-ID: <391252.rc2008316635@nixpkgs.nixlore.dev>
In-Reply-To: <391252.patch.e69c6d0fdc39@nixpkgs.nixlore.dev>
References: <391252@nixpkgs.nixlore.dev> <391252.patch.e69c6d0fdc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391252#discussion_r2008316635
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -2,6 +2,9 @@
>    generateSplicesForMkScope,
>    makeScopeWithSplicing',
>  }:
> +let
> +  pluginHashes = builtins.fromJSON (builtins.readFile ./plugins.json);

```suggestion
  pluginHashes = lib.importJSON ./plugins.json;
```
