From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Sun, 27 Oct 2024 15:58:41 +0000
Message-ID: <308515.rc1818130351@nixpkgs.nixlore.dev>
In-Reply-To: <308515.rc1812139961@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.rc1812139961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1818130351
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyra-cursors/package.nix b/pkgs/by-name/ly/lyra-cursors/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  selectedStyles =
> +    if (styles == [ ]) then
> +      validStyles
> +    else
> +      let unknown = lib.subtractLists validStyles styles; in
> +      if (unknown != [ ]) then
> +        throw "Unknown style(s): ${lib.concatStringsSep " " unknown}"
> +      else styles;

Since the build script already expects the names of the styles to build, I don't think this is a lot of extra effort. I don't see a reason not to give the user the ability to remove styles they don't want for whatever reason, especially since this doesn't pose any drawbacks for users who want the full theme.
