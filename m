From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Thu, 26 Oct 2023 23:02:23 +0000
Message-ID: <263010.rc1373907068@nixpkgs.nixlore.dev>
In-Reply-To: <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1373907068
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    hash = "sha256-x/Rar80jwBX64pW+uv0edhlC44OP1b1e2vnJLFGlIms=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ poetry-core ];
> +
> +  postInstall = ''
> +    # redunant execute permissions on file, that fails when run

Final nit: The current comment may indicate there is a shortcoming with the packaging and not the upstream
```suggestion
    # file has shebang but cant be run due to a relative import, has proper entrypoint in /bin
```
