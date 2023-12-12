From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 09:18:31 +0000
Message-ID: <273068.rc1423698401@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1423612792@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1423612792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423698401
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -279,7 +285,16 @@ in buildFHSEnv rec {
>      exec steam ${extraArgs} "$@"
>    '';
>  
> -  inherit extraBwrapArgs;
> +  # steamwebhelper deletes unrelated electron programs' singleton cookies from /tmp on startup
> +  privateTmp = true;

Commit messages are for backgrounds/motivations for the commit's changes.  
Code comments are for extended info on certain pieces of unexpected or unintuitive code.

If someone came around in the future and sees this, they need to be able to verify the bug still exists and therefore need the upstream issue link. They shouldn't have to dig that out of a blame in the first place but additionally, the blame may no longer even point to your original commit as there may have been multiple refactors in the mean time.
