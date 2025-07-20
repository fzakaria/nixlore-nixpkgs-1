From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/onlyoffice: fix gixy error
Date: Sun, 20 Jul 2025 09:08:43 +0000
Message-ID: <419765.rc2217711724@nixpkgs.nixlore.dev>
In-Reply-To: <419765.patch.baf12ad37827@nixpkgs.nixlore.dev>
References: <419765@nixpkgs.nixlore.dev> <419765.patch.baf12ad37827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419765#discussion_r2217711724
X-GitHub-Login: raboof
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

Some of this configuration comes from 'upstream', such as https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/nginx/includes/ds-docservice.conf.m4

I can't trace this particular line to that, though, so this seems like a safe change. Changing any of the directives that come from 'upstream' might require some more thought - though possibly still OK, just a matter of documenting the provenance better.
