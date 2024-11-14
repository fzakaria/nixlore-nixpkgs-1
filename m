From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 14 Nov 2024 00:45:56 +0000
Message-ID: <310484.rc1841372087@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1841074662@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1841074662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1841372087
X-GitHub-Login: fidgetingbits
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

I might not understand what you mean, but I think the test on line 35 of nixos/tests/password-option-override-ordering.nix that I added shows that initialPassword actually overrides hashedPassword (a non-initial password option), which conflicts with what you are saying?
