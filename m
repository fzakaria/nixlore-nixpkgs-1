From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gazelle-origin: migrate to by-name
Date: Tue, 15 Jul 2025 19:06:57 +0000
Message-ID: <425538.rc2208434304@nixpkgs.nixlore.dev>
In-Reply-To: <425538.patch.5f36419fef80@nixpkgs.nixlore.dev>
References: <425538@nixpkgs.nixlore.dev> <425538.patch.5f36419fef80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425538#discussion_r2208434304
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gazelle-origin/package.nix b/pkgs/by-name/ga/gazelle-origin/package.nix
> @@ -1,39 +1,36 @@
> [...]
>      owner = "spinfast319";
> -    rev = version;
> +    tag = version;
>      hash = "sha256-+yMKnfG2f+A1/MxSBFLaHfpCgI2m968iXqt+2QanM/c=";
>    };
> 
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with python3Packages; [


```suggestion
  dependencies = with python3Packages; [
```
