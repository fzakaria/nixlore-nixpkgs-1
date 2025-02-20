From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Thu, 20 Feb 2025 17:26:46 +0000
Message-ID: <369799.rc1964056011@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r1964056011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -2,20 +2,25 @@
> [...]
> +    sha256 = "sha256-wQqRH8ZSBB6HVOX/Bl4GlCKTQiDiyZnu+Q82BIRe7iI=";
>    };
>  
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
>    sourceRoot = "${src.name}/src";
>  
>    propagatedBuildInputs = with python3.pkgs; [

```suggestion
  build-system = [ python3.pkgs.setuptools ];

  dependencies = with python3.pkgs; [
```
