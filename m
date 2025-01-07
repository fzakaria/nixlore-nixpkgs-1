From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 07 Jan 2025 18:24:36 +0000
Message-ID: <367757.rc1905880794@nixpkgs.nixlore.dev>
In-Reply-To: <367757.rc1903169937@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.rc1903169937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1905880794
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -93,7 +93,7 @@ let
>    # The idea is to match everything that looks like `$term =`
>    # but not `# $term something something`
>    # or `# $term = some value` because those are comments.
> -  configContainsSetting = lines: term: (match "^[^#]*\b${term}\b.*=" lines) != null;
> +  configContainsSetting = lines: term: (match "^[^#]*${term}[[:blank:]]*=.*" lines) != null;

So my version more closely matches the original regex which has the same over-matching, but I'm unsure if it is intended like that or not. I read up on the dovecot configuration docs, still unclear.
