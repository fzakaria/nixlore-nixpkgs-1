From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: force build with go 1.20
Date: Tue, 07 Nov 2023 20:07:25 +0000
Message-ID: <265445.rc1385495712@nixpkgs.nixlore.dev>
In-Reply-To: <265445.rc1382473477@nixpkgs.nixlore.dev>
References: <265445@nixpkgs.nixlore.dev> <265445.rc1382473477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265445#discussion_r1385495712
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -1,9 +1,16 @@
> +# Gomplate 3.x does not build with go > 1.20.
> +# Version 4 of gomplate (yet unreleased) should not have this issue.
> +#
> +# see https://github.com/hairyhenderson/gomplate/issues/1872
> +
>  { lib
> -, buildGoModule
> +#, buildGoModule

If you look at the average package's commit history it's very uncommon for the maintainer and the maintainer alone to (er..) maintain it.
