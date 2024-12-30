From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql-workbench: fix build, modernize and clean up deps
Date: Mon, 30 Dec 2024 18:22:39 +0000
Message-ID: <344547.rc1899719232@nixpkgs.nixlore.dev>
In-Reply-To: <344547.patch.37cbc94dc6a0@nixpkgs.nixlore.dev>
References: <344547@nixpkgs.nixlore.dev> <344547.patch.37cbc94dc6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344547#discussion_r1899719232
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
> @@ -3,49 +3,52 @@
> [...]
> -  inherit (python3.pkgs) paramiko pycairo pyodbc;
> +  # for some reason the package doesn't build with swig 4.3.0
> +  swig_4_2 = swig.overrideAttrs (prevAttrs: {
> +    version = "4.2.1";
> +    src = prevAttrs.src.overrideAttrs {
> +      outputHash = "sha256-VlUsiRZLScmbC7hZDzKqUr9481YXVwo0eXT/jy6Fda8=";
> +    };
> +  });

eval doesn't like this 

```bash
… while evaluating the attribute 'changelog'
         at /home/khaneliman/.local/cache/nixpkgs-review/pr-344547-1/nixpkgs/pkgs/by-name/sw/swig/package.nix:44:5:
           43|   meta = {
           44|     changelog = "https://github.com/swig/swig/blob/${finalAttrs.src.rev}/CHANGES.current";
             |     ^
           45|     description = "Interface compiler that connects C/C++ code to higher-level languages";

       … while evaluating the attribute 'src.rev'
         at /home/khaneliman/.local/cache/nixpkgs-review/pr-344547-1/nixpkgs/pkgs/by-name/my/mysql-workbench/package.nix:44:5:
           43|     version = "4.2.1";
           44|     src = prevAttrs.src.overrideAttrs {
             |     ^
           45|       outputHash = "sha256-VlUsiRZLScmbC7hZDzKqUr9481YXVwo0eXT/jy6Fda8=";

       error: attribute 'rev' missing
       at /home/khaneliman/.local/cache/nixpkgs-review/pr-344547-1/nixpkgs/pkgs/by-name/sw/swig/package.nix:44:54:
           43|   meta = {
           44|     changelog = "https://github.com/swig/swig/blob/${finalAttrs.src.rev}/CHANGES.current";
             |                                                      ^
           45|     description = "Interface compiler that connects C/C++ code to higher-level languages";
