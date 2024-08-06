From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: fix withPackages invocation
Date: Tue, 06 Aug 2024 03:58:01 +0000
Message-ID: <331660.rc1704876462@nixpkgs.nixlore.dev>
In-Reply-To: <331660.rc1704481761@nixpkgs.nixlore.dev>
References: <331660@nixpkgs.nixlore.dev> <331660.rc1704481761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331660#discussion_r1704876462
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -131,7 +131,8 @@ buildGoModule rec {
>        ''
>          mkdir -p $out/bin
>          makeWrapper ${pulumi}/bin/pulumi $out/bin/pulumi \
> -          --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib
> +          --suffix PATH : ${lib.makeSearchPath "bin" (f pulumiPackages)} \

Done
