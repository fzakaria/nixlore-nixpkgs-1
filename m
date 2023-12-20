From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: add Guix home support
Date: Wed, 20 Dec 2023 13:19:36 +0000
Message-ID: <274192.rc1432705653@nixpkgs.nixlore.dev>
In-Reply-To: <274192.rc1427588645@nixpkgs.nixlore.dev>
References: <274192@nixpkgs.nixlore.dev> <274192.rc1427588645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274192#discussion_r1432705653
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -262,20 +270,31 @@ in
>        # ephemeral setups where only certain part of the filesystem is
>        # persistent (e.g., "Erase my darlings"-type of setup).
>        system.userActivationScripts.guix-activate-user-profiles.text = let
> +        guixProfile = profile: "${cfg.stateDir}/guix/profiles/per-user/\${USER}/${profile}";
> +        linkProfile = profile: location: let
> +          userProfile = guixProfile profile;
> +        in ''
> +          [ -d "${userProfile}" ] && [ -L "${location}" ] || ln -sf "${userProfile}" "${location}"

Good catch!
