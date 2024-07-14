From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 16:35:55 +0000
Message-ID: <326745.rc1677166951@nixpkgs.nixlore.dev>
In-Reply-To: <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677166951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
> +    "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
> +  ];
> +
> +  buildPhase = ''
> +    make
> +    make docs
> +  '';

```suggestion
  postBuild = ''
    make docs
  '';
```
or is that failing?
