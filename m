From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: use Elixir 1.15
Date: Tue, 07 Nov 2023 12:03:59 +0000
Message-ID: <266035.rc1384811551@nixpkgs.nixlore.dev>
In-Reply-To: <266035.rc1384726518@nixpkgs.nixlore.dev>
References: <266035@nixpkgs.nixlore.dev> <266035.rc1384726518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266035#discussion_r1384811551
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6030,8 +6030,6 @@ with pkgs;
>    moar = callPackage ../tools/misc/moar { };
>  
>    mobilizon = callPackage ../servers/mobilizon {
> -    elixir = elixir_1_14;

@erictapen the problem with leaving it unpinned is that when the update to 1_16 is done, everyone involved in the PR has to remember the individual choices of every package maintainers (mobilizon maintainers prefer it unpinned and are ok with breakage). Someone might object to the PR by seeing ofborg not passing and asking to wait on the maintainers for comment / feedback.
Having it pinned makes sure that when he maintainers have time they can consciously make the update , but even if they dont have time right away , the applicatiom continues to work.
If you dont feel too strong about not pinning, im very much in favor of pinning.
