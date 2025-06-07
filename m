From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: bugfix postInstall hook and options
Date: Sat, 07 Jun 2025 13:17:33 +0000
Message-ID: <414592.rc2133829105@nixpkgs.nixlore.dev>
In-Reply-To: <414592.rc2133434652@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev> <414592.rc2133434652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592#discussion_r2133829105
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -76,29 +76,29 @@ let
> [...]
>          };
> 
>          stateDir = mkOption {
>            type = types.path;
>            default = "/var/lib/drupal/${name}";
>            defaultText = "/var/lib/drupal/<name>";
> -          description = "The location of the Drupal site state directory.";
> +          description = "The location of the Drupal site state directory. Stores files that developers can edit and interact with.";

I guess you don't have to, but from the development angle it at least makes it easier to understand that this is where you would go to modify or build something.

Would you prefer a different wording?
