From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: #242084 follow up to fix defaultText
Date: Wed, 15 Jan 2025 12:35:54 +0000
Message-ID: <373472.rc1916561675@nixpkgs.nixlore.dev>
In-Reply-To: <373472.rc1914851713@nixpkgs.nixlore.dev>
References: <373472@nixpkgs.nixlore.dev> <373472.rc1914851713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373472#discussion_r1916561675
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

Using options for that is ugly and in my experience is usually not doing what you want especially if you extend the module somehow out of tree and change the default value. Then I always ran into problems and things broke in very weird ways.
