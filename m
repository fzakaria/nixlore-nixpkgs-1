From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Mon, 02 Jun 2025 18:03:12 +0000
Message-ID: <410186.rc2121825890@nixpkgs.nixlore.dev>
In-Reply-To: <410186.patch.abda866f1721@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev> <410186.patch.abda866f1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#discussion_r2121825890
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -211,6 +211,27 @@ let
> [...]
> +
> +        The function is passed the URL as a string, and is expected to return a new URL, or null if the given URL should not be attempted.
> +
> +        This function is applied _prior_ to resolving mirror:// URLs.
> +
> +        The intended use is to allow URL rewriting to insert company-internal mirrors, or work around company firewalls and similar network restrictions.
> +      '';
> +      default = (url: url);

this is `lib.id`
