From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Fri, 12 Jul 2024 15:57:02 +0000
Message-ID: <326398.rc1676140242@nixpkgs.nixlore.dev>
In-Reply-To: <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1676140242
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -55,7 +55,7 @@ python.pkgs.buildPythonPackage rec {
>    '';
>  
>    passthru.updateScript = nix-update-script {};
> -  passthru.python = python;
> +  passthru.python = python';
>    # PYTHONPATH of all dependencies used by the package
>    passthru.pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;

```suggestion
  passthru.pythonPath = python'.pkgs.makePythonPath propagatedBuildInputs;
```
