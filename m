From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Dec 2023 17:24:35 +0000
Message-ID: <276937.rc1436547595@nixpkgs.nixlore.dev>
In-Reply-To: <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1436547595
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "2.5.0";
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "egara";
> +    repo = "buttermanager";
> +    rev = "${version}";

String interpolation is not needed when version is the same as rev.
```suggestion
    rev = version;
```
