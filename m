From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/onlyoffice: fix gixy error
Date: Thu, 14 Aug 2025 11:58:31 +0000
Message-ID: <419765.rc2276425735@nixpkgs.nixlore.dev>
In-Reply-To: <419765.rc2217711724@nixpkgs.nixlore.dev>
References: <419765@nixpkgs.nixlore.dev> <419765.rc2217711724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419765#discussion_r2276425735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -145,7 +145,7 @@ in
>                '';
>              "~* ^(\\/cache\\/files.*)(\\/.*)".extraConfig = ''
>                alias /var/lib/onlyoffice/documentserver/App_Data$1;
> -              add_header Content-Disposition "attachment; filename*=UTF-8''$arg_filename";
> +              more_set_headers Content-Disposition "attachment; filename*=UTF-8''$arg_filename";

It is from here https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/nginx/includes/ds-docservice.conf.m4#L44

but we mainly change it to fix the gixy error
