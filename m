From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sat, 15 Jun 2024 19:40:17 +0000
Message-ID: <311811.rc1641425122@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632390436@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632390436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1641425122
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -125,4 +128,11 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.tests = {
>      inherit cmake nix samba;
>    };
> +
> +  # bsdtar is detected as "cannot" because its exec is internal to

Is this on the right one? I'm not sure about moving it into the multiline string. I do like moving it closer, but I think I prefer the clearer legibility of it being a comment at the Nix level. 

If we need to leave breadcrumbs for more executables, the comments can just be converted into a bulleted list?
