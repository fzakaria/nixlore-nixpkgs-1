From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nosql-workbench: init at 3.11.0
Date: Thu, 22 Feb 2024 19:29:38 +0000
Message-ID: <290491.rc1499812536@nixpkgs.nixlore.dev>
In-Reply-To: <290491.patch.ea6c85e31970@nixpkgs.nixlore.dev>
References: <290491@nixpkgs.nixlore.dev> <290491.patch.ea6c85e31970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290491#discussion_r1499812536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +} else appimageTools.wrapType2 {
> +  inherit pname version src meta;
> +
> +  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [
> +    # Required to run DynamoDB locally
> +    pkgs.jdk21

```suggestion
  extraPkgs = ps: (appimageTools.defaultFhsEnvArgs.multiPkgs ps) ++ [
    # Required to run DynamoDB locally
    ps.jdk21
```
to avoid confusion with pkgs, we usually use something different
