From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:48:35 +0000
Message-ID: <422308.rc2550203434@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550103038@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550103038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550203434
X-GitHub-Login: drupol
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

It is true that `uri` is not required at the moment, I removed it.
