From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 01:41:59 +0000
Message-ID: <301010.rc1554478648@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554478648
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> +{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, buildNpmPackage }:
> +let
> +
> +  version = "3.3.4";
> +  gsrc = fetchFromGitHub {
> +    owner = "rnwood";
> +    repo = "smtp4dev";
> +    rev = "${version}";

```suggestion
    rev = version;
```
nit: no need to do a string substitution here
