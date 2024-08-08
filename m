From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Thu, 08 Aug 2024 17:02:15 +0000
Message-ID: <331873.rc1709932019@nixpkgs.nixlore.dev>
In-Reply-To: <331873.patch.727fafa66f74@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.patch.727fafa66f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1709932019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -42,7 +42,7 @@ let
>  
>    iso =
>      (import ../lib/eval-config.nix {
> -      inherit system;
> +      inherit system pkgs;
>        modules = [

- `pkgs` is a redundant argument we might want to get rid of; see comment in `eval-config.nix` - use the option instead
- It'd be good to make sure we're not accidentally ignoring any of the `nixpkgs.*` settings by making them read-only.
- `system` is also redundant, because it's only needed for creating a `pkgs`, which we already have.

```suggestion
      modules = [
        { nixpkgs.pkgs = pkgs; }
        ../modules/misc/nixpkgs/read-only.nix
```

(Same applies to the other `eval-config.nix` calls)
