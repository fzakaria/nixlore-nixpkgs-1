From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Sun, 07 Jul 2024 07:17:48 +0000
Message-ID: <323744.rc1667625508@nixpkgs.nixlore.dev>
In-Reply-To: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev> <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#discussion_r1667625508
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "MetaCubeX";
> +    repo = "geo";
> +    rev = "v${version}";
> +    hash = "sha256-lwFBevf3iP90LgnfUqweCjPBJPr2vMFtRqQXXUC+cRA=";
> +  };
> +

```nix
  postPatch = ''
    sed -iE 's/^[[:blank:]]*Version.*/Version = "${version}"/' constant.go
  '';
```
