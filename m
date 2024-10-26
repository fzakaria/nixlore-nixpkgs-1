From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update graylog
Date: Sat, 26 Oct 2024 19:09:59 +0000
Message-ID: <349057.rc1817907976@nixpkgs.nixlore.dev>
In-Reply-To: <349057.patch.844512f9494a@nixpkgs.nixlore.dev>
References: <349057@nixpkgs.nixlore.dev> <349057.patch.844512f9494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349057#discussion_r1817907976
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
> @@ -35,8 +35,8 @@ in
>  
>        package = lib.mkOption {
>          type = lib.types.package;
> -        default = if lib.versionOlder config.system.stateVersion "23.05" then pkgs.graylog-3_3 else pkgs.graylog-5_1;
> -        defaultText = lib.literalExpression (if lib.versionOlder config.system.stateVersion "23.05" then "pkgs.graylog-3_3" else "pkgs.graylog-5_1");
> +        default = pkgs.graylog-6_0;
> +        defaultText = lib.literalExpression "pkgs.graylog-6_0";

I'm not so happy with silently changing the default for all state versions. It's probably the easiest to add an assertion for old state versions like in https://github.com/NixOS/nixpkgs/pull/345625/files#diff-5834a9cebfb2c9d2d6863e68be9c225f325f77d1c5a1a5e55f66fa3298995a93R90 or only set the default when the state version is >=25.05
