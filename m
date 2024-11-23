From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sat, 23 Nov 2024 11:23:43 +0000
Message-ID: <310484.rc1855175519@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1855175519
X-GitHub-Login: Ma27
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

Line 57 of the password-option-* test says `hashedPassword -> ... -> password`, so the override is the other way round here, right?
