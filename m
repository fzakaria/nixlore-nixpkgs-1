From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 17:25:33 +0000
Message-ID: <328764.rc1685781754@nixpkgs.nixlore.dev>
In-Reply-To: <328764.patch.ceb2d0c69346@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.patch.ceb2d0c69346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685781754
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/ppfetch/package.nix b/pkgs/by-name/pp/ppfetch/package.nix
> @@ -0,0 +1,29 @@
> +{ stdenvNoCC, lib, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation rec {

Use of `finalAttrs` is generally preferred over `rec`. If this suggestion is accepted remember to close the newly opened parenthesis before `finalAttrs` at the end of the file.
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
