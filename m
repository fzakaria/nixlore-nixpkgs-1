From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Wed, 13 Nov 2024 19:50:49 +0000
Message-ID: <310484.rc1841074662@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1841074662
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -352,7 +357,8 @@ let
>            promptly.
>  
>            Note that the {option}`password` option will override this
> -          option if both are set.
> +          option if both are set. One exception to this rule is if
> +          `systemd.sysusers.enable = true;`.

Hmm after reading through the code it seems to me as if all non-initial password options would override this.
