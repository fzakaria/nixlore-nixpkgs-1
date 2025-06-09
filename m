From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: bugfix postInstall hook and options
Date: Mon, 09 Jun 2025 13:44:04 +0000
Message-ID: <414592.rc2135752246@nixpkgs.nixlore.dev>
In-Reply-To: <414592.rc2133434652@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev> <414592.rc2133434652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592#discussion_r2135752246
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

I've had some time to think about this and I think I agree, there's no real need to update these doc strings at this time. I'll revert these back to the original strings and make this PR more focused on fixing bugs.
