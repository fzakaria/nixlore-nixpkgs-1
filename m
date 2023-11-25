From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendDerivation': init to fix overriding issues caused by lib.extendDerivation
Date: Sat, 25 Nov 2023 06:06:18 +0000
Message-ID: <269785.rc1404751654@nixpkgs.nixlore.dev>
In-Reply-To: <269785.patch.87c9a091537a@nixpkgs.nixlore.dev>
References: <269785@nixpkgs.nixlore.dev> <269785.patch.87c9a091537a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269785#discussion_r1404751654
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -20,10 +20,67 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> -- Create the first release note entry in this section!
> +- `lib.extendDerivation` no longer attach the overriders (attributes that performs overriding) of a derivation directly (wrongly) onto each outputs.
> +  ```nix
> +  (pkgs.cpio.debug.overrideAttrs { }).outpunName

```suggestion
  (pkgs.cpio.debug.overrideAttrs { }).outputName
```
Maybe a typo?
