From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: #242084 follow up to fix defaultText
Date: Tue, 14 Jan 2025 09:23:12 +0000
Message-ID: <373472.rc1914495629@nixpkgs.nixlore.dev>
In-Reply-To: <373472.patch.0e46bf122240@nixpkgs.nixlore.dev>
References: <373472@nixpkgs.nixlore.dev> <373472.patch.0e46bf122240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373472#discussion_r1914495629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -259,7 +259,7 @@ in
>        directory = lib.mkOption {
>          type = lib.types.str;
>          default = cfg.dataDir + "/export";
> -        defaultText = "\${dataDir}/export";
> +        defaultText = lib.literalExpression "$''{config.services.paperless.dataDir}/export";

@atemu this is wrong, see https://search.nixos.org/options?channel=unstable&show=services.paperless.exporter.directory&from=0&size=50&sort=relevance&type=packages&query=.paperless.
