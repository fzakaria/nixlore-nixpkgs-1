From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martian-grotesk: init at 1.0.0
Date: Sun, 22 Jun 2025 01:51:32 +0000
Message-ID: <418853.rc2160199010@nixpkgs.nixlore.dev>
In-Reply-To: <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
References: <418853@nixpkgs.nixlore.dev> <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418853#discussion_r2160199010
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martian-grotesk/package.nix b/pkgs/by-name/ma/martian-grotesk/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Using rec in this context is discouraged because it makes it harder to see which variable uses are recursive.
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
