From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 06 Apr 2026 12:13:37 +0000
Message-ID: <318740.rc3039368837@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r3039368837
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -85,9 +90,21 @@ let
> [...]
>          phpOptions = mkOption {
> -          type = types.lines;
> +          type =
> +            with types;
> +            attrsOf (oneOf [
> +              str
> +              int
> +            ]);

In the release-notes you claim

> Supplying the PHP configuration as strings is still supported but will get deprecated in future versions

How is that done when the type here is literally `attrsOf`?

That being said, I'd like to have one release that gives a loud migration warning. I know people out there having a ton of PHP vhosts deployed in their infrastructure and a window of one month to migrate all of this between two NixOS releases is hardly possible.
