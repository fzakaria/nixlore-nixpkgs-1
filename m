From: "EmergentMind" <EmergentMind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 18:04:06 +0000
Message-ID: <310484.rc1859024301@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1859024301
X-GitHub-Login: EmergentMind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -329,8 +333,10 @@ let
> [...]
>            equivalent to setting the {option}`hashedPassword` option.
>  
> -          Note that the {option}`hashedPassword` option will override
> -          this option if both are set.
> +          Note that, when {option}`users.mutableUsers` is true, the {option}`hashedPassword`
> +          option will override both the {option}`user.initialHashedPassword` option and
> +          `{option}`user.initialPassword` if set. One exception to this rule is if
> +          [](#opt-systemd.sysusers.enable) is true.

What is the exception?
Perhaps editing to something like: "... is true, in which case only `initialPassword`, `initialHashedPassword`, and `hashedPasswordFile` options will be used."

This also applies to Note one line 360
