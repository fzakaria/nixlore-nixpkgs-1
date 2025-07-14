From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 20:28:53 +0000
Message-ID: <424954.rc2205750800@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205428930@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205750800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -62,24 +87,125 @@ in
> [...]
> +              ];
> +              default = "=";
> +              description = ''
> +                Separator character in generated addresses
> +              '';
> +            };
> +
> +            srs-domain = lib.mkOption {

You can just set it to the first domain in domains but we should really set it to something different. 

Also see https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/431#note_2620645296 with the troubles I have discovered without it.
