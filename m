From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:00:13 +0000
Message-ID: <402019.rc2197670628@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197670628
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +  ];
> +
> +  postPatch =
> +    if stdenv.isDarwin then
> +      ''
> +        name=$(basename $TMP)
> +        mkdir -p /tmp/$name/source/build/resources
> +        cp ${depthai-data}/share/resources/* /tmp/$name/source/build/resources

Why not


```suggestion
        mkdir -p $TMP/source/build/resources
        cp ${depthai-data}/share/resources/* $TMP/source/build/resources
```
