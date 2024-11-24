From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update graylog
Date: Sun, 24 Nov 2024 18:33:31 +0000
Message-ID: <349057.rc1855509402@nixpkgs.nixlore.dev>
In-Reply-To: <349057.rc1817907976@nixpkgs.nixlore.dev>
References: <349057@nixpkgs.nixlore.dev> <349057.rc1817907976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349057#discussion_r1855509402
X-GitHub-Login: bbenno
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

Thank you very much for pointing out the assertion pattern that I was not aware of.

However, after grep'ing for this pattern and recognizing that it is only used for UniFi, I decided to go with the pattern PostgreSQL uses:

in the options part
https://github.com/NixOS/nixpkgs/blob/924dd674814aaf618e329dd252e07f9a083c5f20/nixos/modules/services/databases/postgresql.nix#L89-L91

In the implementation part (`config = mkIf cfg.enable`)
https://github.com/NixOS/nixpkgs/blob/924dd674814aaf618e329dd252e07f9a083c5f20/nixos/modules/services/databases/postgresql.nix#L491-L512
