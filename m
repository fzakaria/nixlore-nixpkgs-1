From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 16:31:04 +0000
Message-ID: <424954.rc2205341177@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205341177
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -62,24 +87,117 @@ in
> [...]
> -          "-"
> -          "="
> -          "+"
> -        ];
> -        default = "=";
> -        description = "First separator character in generated addresses";
> +                ::: {.warning}
> +                For privacy reasons the domain used for SRS should not be used as a regular mail domain!

IIUC, this warning is oversimplified. [Upstream says](https://github.com/roehling/postsrsd/blob/a20e0b646c87f13cc013dd8aa8c221283a5a06b1/doc/postsrsd.conf#L30-L32) (emphasis mine):

> It is recommended that you use a dedicated mail domain for SRS *if
> you serve multiple unrelated domains* (e.g. for your customers), to prevent
> privacy issues
