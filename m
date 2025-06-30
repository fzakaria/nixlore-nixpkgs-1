From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Mon, 30 Jun 2025 10:11:38 +0000
Message-ID: <418378.rc2174721199@nixpkgs.nixlore.dev>
In-Reply-To: <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2174721199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1142,15 +1172,16 @@ in
> [...]
>                      "--data-dir" = ''"${datadir}/data"'';
>                    }
>                  );
>                in
>                ''
>                  ${mkExport dbpass}
> -                ${mkExport adminpass}
> +                ${if adminpass != null then mkExport adminpass else ""}

```suggestion
                ${lib.optionalString (adminpass != null) mkExport adminpass}
```
