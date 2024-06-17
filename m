From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 17 Jun 2024 14:42:41 +0000
Message-ID: <308720.rc1642932487@nixpkgs.nixlore.dev>
In-Reply-To: <308720.rc1592196674@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.rc1592196674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1642932487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-QapDR964Tn+RxXdkGqCQXacdmlSapF841Y84n4d/6VI=";
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  # PixivFE require files from source code
> +  postInstall = ''
> +    wrapProgram $out/bin/pixivfe \
> +      --chdir ${src}

This adds a dependency on the source code. We normally do not want that. You likely want to land in $out and copy some missing files to $out/share/pixivfe or so
