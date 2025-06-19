From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtee: init at 1.1.3
Date: Thu, 19 Jun 2025 11:01:49 +0000
Message-ID: <417973.rc2156731060@nixpkgs.nixlore.dev>
In-Reply-To: <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
References: <417973@nixpkgs.nixlore.dev> <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417973#discussion_r2156731060
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtee/package.nix b/pkgs/by-name/dt/dtee/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    diffutils
> +    findutils
> +    glibcLocales # For tests that check translations work
> +  ];
> +
> +  # Use the correct copyright year on the man page (workaround for https://github.com/sphinx-doc/sphinx/issues/13231)
> +  preBuild = ''
> +    SOURCE_DATE_EPOCH=$(python3 $NIX_BUILD_TOP/$sourceRoot/release_date.py -e ${version}) || exit 1

```suggestion
    SOURCE_DATE_EPOCH=$(python3 $NIX_BUILD_TOP/$sourceRoot/release_date.py -e ${finalAttrs.version}) || exit 1
```
