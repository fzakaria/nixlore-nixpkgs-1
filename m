From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: bugfix postInstall hook and options
Date: Sat, 07 Jun 2025 13:15:23 +0000
Message-ID: <414592.rc2133827805@nixpkgs.nixlore.dev>
In-Reply-To: <414592.rc2133491252@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev> <414592.rc2133491252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592#discussion_r2133827805
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -50,7 +50,7 @@ let
>          runHook postInstall
>        '';
>  
> -      postInstallPhase = ''
> +      postInstall = ''

Yes and no. The tests are currently just checking to make sure that the supporting services are running-- MYSQL, the webserver, and the PHPFPM service. The tests aren't going quite deep enough to visit localhost and attempting to install  Drupal using the web installer. 

I tried this out recently which is how I found it. The package builds just fine and the tests go so far as to prove that a working web environment exists, but without explicitly writing your own installPhase, there are no symlinks present in the system to make it so Drupal can find the assets it needs in the state directory.

Maybe we should have an assertion that checks to make sure that certain symlinks exist and warn the user if they don't?
