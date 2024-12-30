From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql-workbench: fix build, modernize and clean up deps
Date: Mon, 30 Dec 2024 18:30:31 +0000
Message-ID: <344547.rc1899723039@nixpkgs.nixlore.dev>
In-Reply-To: <344547.rc1899719232@nixpkgs.nixlore.dev>
References: <344547@nixpkgs.nixlore.dev> <344547.rc1899719232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344547#discussion_r1899723039
X-GitHub-Login: TomaSajt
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

Ah, I see that `fetchFromGitHub` uses `// { inherit rev; }` to put the `rev` value onto the derivation...
and `overrideAttrs` destroys that.
I guess I'll use the intended method: `.override`.

(I used overrideAttrs, since that's supposed to be fetcher-agnostic)
