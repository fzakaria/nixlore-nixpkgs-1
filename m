From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 22:59:35 +0000
Message-ID: <333137.rc1716066750@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716066750
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -51,11 +51,13 @@ let
>        else null
>      );
>  
> +  cleanModule = lib.flip removeAttrs [ "link" "funding" ];

Could you add comment above this explaining why `link` and `funding` are omitted?
