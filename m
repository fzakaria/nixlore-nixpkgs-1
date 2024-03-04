From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Mon, 04 Mar 2024 00:26:09 +0000
Message-ID: <282912.rc1510451269@nixpkgs.nixlore.dev>
In-Reply-To: <282912.patch.55a16a6282d8@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev> <282912.patch.55a16a6282d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#discussion_r1510451269
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -214,7 +214,7 @@ in
>              ${pkg}/opt/healthchecks/manage.py collectstatic --no-input
>              ${pkg}/opt/healthchecks/manage.py remove_stale_contenttypes --no-input
>              ${pkg}/opt/healthchecks/manage.py compress
> -          '';
> +          '' + lib.optionalString (cfg.settings.DEBUG != "True") "${pkg}/opt/healthchecks/manage.py compress";

Nope, it's not me -- this line needs to *replace* the line above it, not be added to it (`compress` is in there twice).
