From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Mon, 15 Jul 2024 11:28:57 +0000
Message-ID: <314820.rc1677678113@nixpkgs.nixlore.dev>
In-Reply-To: <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1677678113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -78,6 +78,7 @@ in {
>        ];
>        config.resource = {
>          spam-filter = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
> +        webadmin = lib.mkDefault "file://${cfg.package}/share/web/webadmin.zip";

Why do we copy the file into the package if we never do anthing with it? It could also be just it's own package to reduce rebuilds.
