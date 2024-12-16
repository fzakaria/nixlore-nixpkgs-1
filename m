From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: verify that we've installed the correct versions of OnlyOffice
Date: Mon, 16 Dec 2024 08:01:28 +0000
Message-ID: <365514.rc1886337389@nixpkgs.nixlore.dev>
In-Reply-To: <365514.patch.ca965ec64f5c@nixpkgs.nixlore.dev>
References: <365514@nixpkgs.nixlore.dev> <365514.patch.ca965ec64f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365514#discussion_r1886337389
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -90,12 +92,19 @@ buildNpmPackage {
> [...]
>    patches = [
>      # fix httpSafePort setting
>      # https://github.com/cryptpad/cryptpad/pull/1571
>      ./0001-env.js-fix-httpSafePort-handling.patch
> +    # https://github.com/cryptpad/cryptpad/pull/1740
> +    (fetchpatch {
> +      name = "Add a `--check-only` command to `install-onlyoffice.sh`";
> +      url = "https://patch-diff.githubusercontent.com/raw/cryptpad/cryptpad/pull/1740.patch";

This isn't stable if you update the PR so perhaps make it a link to the commit itself or just include it here as a separate file like I did for the other one?

(If I had any hope it would get merged quickly I wouldn't mind, but I haven't had much luck in the past with contributing to cryptpad, I wish you more success! It's great to strive to upstream things like this.)
