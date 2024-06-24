From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Mon, 24 Jun 2024 05:38:40 +0000
Message-ID: <321785.rc1650373226@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649750209@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649750209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1650373226
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22032,7 +22032,7 @@ with pkgs;
>  
>    libglibutil = callPackage ../development/libraries/libglibutil { };
>  
> -  libgnome-keyring = callPackage ../development/libraries/libgnome-keyring { };
> +  libgnome-keyring = gnome.libgnome-keyring;

> Well, one difference is that the newer version marks everything deprecated so it can cause problems if some project has deprecations disabled. But I do not expect that to happen – most consumers do not even include the headers, they just dlopen the library. And I would expect sizeable portion to be unused – the library has been deprecated for over 10 years.
> 
> Here is the abidiff for peace of mind:

OK Great it's nice to get confidence that this won't break anything, but still, the reason to add a `lib.warn` is to distribute the update - that's our role as a distribution IMO (same arguments as in the ["How to introduce a breaking version bump" discourse thread](https://discourse.nixos.org/t/how-to-introduce-a-breaking-version-bump/46746)).
