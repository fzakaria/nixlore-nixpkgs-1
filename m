From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Sat, 16 Aug 2025 02:22:56 +0000
Message-ID: <391587.rc2280143557@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r2280143557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  build-system = [
    python3.pkgs.setuptools
  ];

  dependencies = with python3.pkgs; [
```
those are the new attributes supposed to be used with pyproject = true
