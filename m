From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Fri, 14 Mar 2025 05:20:50 +0000
Message-ID: <388285.rc1994831612@nixpkgs.nixlore.dev>
In-Reply-To: <388285.patch.430697a39461@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev> <388285.patch.430697a39461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285#discussion_r1994831612
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
> @@ -83,4 +84,45 @@ in
> [...]
> +        let
> +          # It is up to the user to tell curl how to authenticate against mods.factorio.com.
> +          # The easiest way is to prefetch the file.
> +          src = fetchurl {
> +            name = file_name;
> +            url = "https://mods.factorio.com${download_url}";
> +            inherit sha1;
> +          };

IIRC you're supposed to use "requireFile", my repo does provide a method to automate downloads tho, it's a bit hacky.

Edit, to clarify You REALLY don't want to use curl with nix with secrets without special consideration, and providing a safe implementation or just use requireFile, the script previous to mine was so bad that in trying to prevent putting secrets in /proc, that's only readable by root for the period it was downloading, it ended up putting them in to /nix/store, which is readable by everyone until GC is called... and was in nixpkgs for about 3 years.
