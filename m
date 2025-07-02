From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `shell` parameter
Date: Wed, 02 Jul 2025 16:20:24 +0000
Message-ID: <421834.rc2180481557@nixpkgs.nixlore.dev>
In-Reply-To: <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
References: <421834@nixpkgs.nixlore.dev> <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421834#discussion_r2180481557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -346,7 +361,7 @@ rec {
>        preferLocalBuild = false;
>        text =
>          ''
> -          #!${runtimeShell}
> +          #!${shell}
>            ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}

```suggestion
          ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") shellOptions}
```
