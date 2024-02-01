From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: init at 0.1.6
Date: Thu, 01 Feb 2024 13:16:48 +0000
Message-ID: <280599.rc1474452083@nixpkgs.nixlore.dev>
In-Reply-To: <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
References: <280599@nixpkgs.nixlore.dev> <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280599#discussion_r1474452083
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    gtk-layer-shell
> +    python3Packages.pygobject3
> +  ];
> +
> +  postPatch = ''
> +    # hard coded paths
> +    substituteInPlace nwg_hello/main.py \
> +      --replace '/etc/nwg-hello' $out/etc/nwg-hello \

```suggestion
      --replace '/etc/nwg-hello' "$out/etc/nwg-hello" \
```
