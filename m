From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 17:31:19 +0000
Message-ID: <321785.rc1649750209@nixpkgs.nixlore.dev>
In-Reply-To: <321785.patch.859183c05892@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.patch.859183c05892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649750209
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

> Those libraries actually have the same API.

Hmm I tend to think maybe we should use a `lib.warn` alias instead? Maybe there are other differences we are not aware of?
