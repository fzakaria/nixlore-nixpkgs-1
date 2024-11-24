From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sun, 24 Nov 2024 04:39:26 +0000
Message-ID: <310484.rc1855358145@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1855175519@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1855175519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1855358145
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -57,9 +57,9 @@ let
> [...]
>      {option}`password` and {option}`hashedPasswordFile`
>      controls what password is set for the user.
> -    {option}`hashedPassword` overrides both
> -    {option}`password` and {option}`hashedPasswordFile`.
> -    {option}`password` overrides {option}`hashedPasswordFile`.
> +    {option}`hashedPasswordFile` overrides both
> +    {option}`password` and {option}`hashedPassword`.
> +    {option}`hashedPassword` overrides {option}`password`.

> Line 57 of the password-option-* test says `hashedPassword -> ... -> password`, so the override is the other way round here, right?

Right good catch on the order being inconsistent with what the test shows. Fixed that. I think maybe I was confused when writing it and following the order implied in https://www.man7.org/linux/man-pages/man8/systemd-sysusers.8.html, which is that hashed passwords will override non-hashed passwords, but in these tests not using systemd-sysusers, so behavior is different.

> Also given that this also depends on mutableUsers somehow, I guess this is also worth mentioning.

I mirrored the non-sysusers test and just turned on mutable, and greg ends up using hashedPassword, instead of initialPassword, which I still need to understand why. Means you are right and that additional exception will have to be noted about that. Otherwise all the behavior appears the same between mutable and immutable.
