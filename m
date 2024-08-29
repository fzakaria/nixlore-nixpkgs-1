From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:52:35 +0000
Message-ID: <338223.rc1736712664@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736712664
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
> @@ -93,10 +93,7 @@ stdenv.mkDerivation rec {
> [...]
>        To instead prioritize this package, set a _lower_ `meta.priority`, or
>        use e.g. `lib.setPrio 5 inetutils`.
> -
> -      Note that the default `meta.priority` is defined in `buildEnv` and is
> -      currently 5.
>      */
> -    priority = (util-linux.meta.priority or 5) + 1;
> +    priority = (util-linux.meta.priority or lib.meta.defaultPriority) + 1;

this priority remains the same (at 6)
