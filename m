From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:18:35 +0000
Message-ID: <422308.rc2550103038@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550103038
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -839,6 +888,16 @@ lib.makeScope pkgs.newScope (
> [...]
> +          ++ lib.optionals (lib.versionAtLeast php.version "8.5") [
> +            {
> +              name = "lexbor";
> +              includeInPHPIniFile = false;
> +            }
> +            {
> +              name = "uri";
> +              includeInPHPIniFile = false;

Right now I end up with an empty out directory: `/nix/store/zxpsfjsaci0igsmpqya7fxkrn9n46g9s-php-uri-8.5.0/lib/php/extensions/`.

So I'm not sure I follow on what this is supposed to be doing.
But it looks like this isn't/shouldn't be needed at all?

If this is only for running the tests, can't we do that in either the main PHP drv (for `uri`) or the `dom` extension (for `lexbor`)?
