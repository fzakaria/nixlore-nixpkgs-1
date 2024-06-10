From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Mon, 10 Jun 2024 20:28:58 +0000
Message-ID: <314820.rc1633790741@nixpkgs.nixlore.dev>
In-Reply-To: <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1633790741
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -62,6 +62,13 @@ rustPlatform.buildRustPackage {
>      ROCKSDB_LIB_DIR = "${rocksdb}/lib";
>    };
>  
> +  postInstall = ''
> +    mkdir -p $out/etc/stalwart $out/share/web/
> +    cp resources/config/spamfilter.toml $out/etc/stalwart/spamfilter.toml
> +    cp -r resources/config/spamfilter $out/etc/stalwart/
> +    cp resources/webadmin.zip $out/share/web/

fyi: since 0.8.1 (being specific https://github.com/stalwartlabs/mail-server/commit/0fc5d40ec1442d3632a25603c50385916a695bb1) the mail-server repo no longer prodives a zip for the webadmin interface.
