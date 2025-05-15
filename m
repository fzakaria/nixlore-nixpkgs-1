From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: deprecate zotero_7 alias
Date: Thu, 15 May 2025 18:11:13 +0000
Message-ID: <407297.rc2091729721@nixpkgs.nixlore.dev>
In-Reply-To: <407297.rc2091704390@nixpkgs.nixlore.dev>
References: <407297@nixpkgs.nixlore.dev> <407297.rc2091704390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407297#discussion_r2091729721
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2050,6 +2050,7 @@ mapAliases {
>    zinc = zincsearch; # Added 2023-05-28
>    zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
>    zkg = throw "'zkg' has been replaced by 'zeek'";
> +  zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-05-15

I feel like it is better to clean up unnecessary aliases. At some point `zotero_7` will point to zotero version 8 and this will have to be updated again. People installing `zotero_7` might wrongly assume that by installing this version, it will always point to zotero version 7 - when in fact that was never the intention.

`zotero_7` is an artifact from when `zotero` was pointing to zotero version 6 and zotero version 7 was in beta. After `zotero` was updated to version 7 upstream `zotero_7` was renamed to `zotero_beta`. In hindsight, `zotero_7` should have been depracted back then already.

In my eyes, this is only pushing back the inevitable and creates more confusion than anything else.
