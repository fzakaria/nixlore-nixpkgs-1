From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fstl: 0.9.4 -> 0.10.0
Date: Fri, 08 Dec 2023 08:32:35 +0000
Message-ID: <264257.rc1420100366@nixpkgs.nixlore.dev>
In-Reply-To: <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
References: <264257@nixpkgs.nixlore.dev> <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264257#discussion_r1420100366
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
> @@ -1,34 +1,26 @@
> [...]
> -  prePatch = ''
> -    sed -i "s|/usr/bin|$out/bin|g" qt/fstl.pro
> -  '';
> -
> -  preBuild = ''
> -    qmake qt/fstl.pro
> -  '';
> +  buildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
Since `cmake` is a build-time only dependency, please add it to nativeBuildInputs.
