From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 10:53:18 +0000
Message-ID: <343919.rc1773110968@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1773107028@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1773107028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1773110968
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  env = {
> +    NIX_LDFLAGS = "-lxml2 -L${lib.getLib (libxml2.override { enableHttp = true; })}/lib";
> +    NIX_CFLAGS_COMPILE =
> +      lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration"

@Aleksanaa Done.
