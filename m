From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sfml: 2.5.1 -> 2.6.1; csfml: 2.5.2 -> 2.6.1
Date: Tue, 21 May 2024 07:56:53 +0000
Message-ID: <312161.rc1607819970@nixpkgs.nixlore.dev>
In-Reply-To: <312161.patch.043ce09b3d7e@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev> <312161.patch.043ce09b3d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161#discussion_r1607819970
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/SFML/SFML/pull/2835.patch";
> +      hash = "sha256-kdOAXR9YPQllx64z9dgwCV+vy0cJvIsZZboZKFc4Q8Q=";
> +      excludes = [ "changelog.md" "CMakeLists.txt" ];
> +    })
> +    ./CMakeLists.txt-pkgconfig.patch
> +  ];
> +

Lets split the package between `out` & `dev`
```suggestion

  outputs = [ "out" "dev" ];
```
