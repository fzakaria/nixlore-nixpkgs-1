From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: fix meta.changelog
Date: Fri, 20 Sep 2024 18:22:10 +0000
Message-ID: <343315.rc1769023509@nixpkgs.nixlore.dev>
In-Reply-To: <343315.patch.00cc352311ac@nixpkgs.nixlore.dev>
References: <343315@nixpkgs.nixlore.dev> <343315.patch.00cc352311ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343315#discussion_r1769023509
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
> @@ -39,7 +38,7 @@ let
>      '';
>      homepage = "https://hoppscotch.com";
>      downloadPage = "https://hoppscotch.com/downloads";
> -    changelog = "https://github.com/hoppscotch/hoppscotch/releases/tag/2024.8.1";
> +    changelog = "https://github.com/hoppscotch/hoppscotch/releases/tag/20${lib.removeSuffix "-0" version}";

This would break with https://github.com/hoppscotch/releases/releases/tag/v24.6.0-3.

Maybe split the string on `-` instead?
