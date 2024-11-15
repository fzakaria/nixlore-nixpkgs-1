From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Netgen: init at 6.2.2405
Date: Fri, 15 Nov 2024 14:21:44 +0000
Message-ID: <355445.rc1843904603@nixpkgs.nixlore.dev>
In-Reply-To: <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
References: <355445@nixpkgs.nixlore.dev> <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355445#discussion_r1843904603
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # get version via version.txt rather than git describe
> +    echo "v${finalAttrs.version}-0" > version.txt
> +    # create dummy catch2 target and use system catch2
> +    echo "add_custom_target(project_catch)" > cmake/external_projects/catch.cmake

We should also make this a patch.
