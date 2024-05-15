From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: fix ldconfig path
Date: Wed, 15 May 2024 14:14:19 +0000
Message-ID: <311951.rc1601733350@nixpkgs.nixlore.dev>
In-Reply-To: <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
References: <311951@nixpkgs.nixlore.dev> <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311951#discussion_r1601733350
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -23,6 +24,19 @@ buildGoModule {
> [...]
> +    ./0001-container-fix-ldconfig-path.patch
> +  ];
> +
> +  postPatch = ''
> +    # Replace the placeholder with the actual path to ldconfig
> +    substituteInPlace runsc/container/container.go \
> +      --replace-fail "@@LDCONFIG@@" ${glibc}/bin/ldconfig
> +  '';

```suggestion
  postPatch = ''
    # Replace the placeholder with the actual path to ldconfig
    substituteInPlace runsc/container/container.go \
      --replace-fail '"/sbin/ldconfig"' ${glibc}/bin/ldconfig
  '';
```
