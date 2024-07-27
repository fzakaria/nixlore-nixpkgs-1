From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{blackdiag,seqdiag,actdiag,nwdiag}: drop nose dependency
Date: Sat, 27 Jul 2024 13:46:08 +0000
Message-ID: <330396.rc1693960741@nixpkgs.nixlore.dev>
In-Reply-To: <330396.patch.f62942d4dfca@nixpkgs.nixlore.dev>
References: <330396@nixpkgs.nixlore.dev> <330396.patch.f62942d4dfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330396#discussion_r1693960741
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blockdiag/default.nix b/pkgs/development/python-modules/blockdiag/default.nix
> @@ -36,8 +36,21 @@ buildPythonPackage rec {
> [...]
> +      hash = "sha256-OkfKJwJtb2DJRXE/8thYnisTFwcfstUFTTJHdM/qBzg=";
> +    })
>    ];
>  
> +  postPatch = ''
> +    # requires network access the url-based icon
> +    # and path-based icon is set to debian logo (/usr/share/pixmaps/debian-logo.png)
> +    rm src/blockdiag/tests/diagrams/node_icon.diag

Opened issues:

* https://github.com/blockdiag/blockdiag/issues/184
* https://github.com/yuzutech/blockdiag/issues/20
