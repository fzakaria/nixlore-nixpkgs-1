From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 26 Feb 2025 15:28:18 +0000
Message-ID: <385040.rc1971822509@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1971822509
X-GitHub-Login: jfly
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
> +  movimCSP = ''"${

This is going to produce a string whose first and last characters are literal quotation marks (`"`), right? But CSP headers don't have these characters in them (as far as I can tell from https://developer.mozilla.org/en-US/docs/Web/HTTP/CSP, at least).

Is the quoting a h2o config/dsl thingy (the semantics of the `header.set` directive)? If it is, I suggest separating the CSP (which is a value that doesn't have quotes in it) from the "h2o config generation" to make it a little clearer what's going on.

(apologies if I'm misunderstanding this)

EDIT: After reading further, I see the quotes came from the original nginx configuration. IMO, all the more reason to separate the true *value* from the mechanism for injecting it into the relevant config files.
