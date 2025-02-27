From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 27 Feb 2025 01:50:44 +0000
Message-ID: <385040.rc1972682484@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc1971828959@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc1971828959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1972682484
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -179,6 +179,17 @@ let
>        "mysql" = "mysql.service";
>      }
>      .${cfg.database.type};
> +
> +  # https://github.com/movim/movim/issues/314

I think the ticket is worded improperly. The ticket writer wants to use a more restrictive CSP, but too much of Movim is using `unsafe-*` directives. This requires a fair bit of effort to completely remove inline CSS & JS—which makes it much easier to *start* by disallowing these features. The reason for linking & tracking that ticket is *if* they ever support a more restrictive set, the module CSP should be restricted as well (or PHP would actual send up the CSP it wants instead of relying on the proxy server if they ever worked on it).
