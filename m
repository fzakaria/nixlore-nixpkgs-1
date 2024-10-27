From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sun, 27 Oct 2024 14:30:55 +0000
Message-ID: <351158.rc1818112850@nixpkgs.nixlore.dev>
In-Reply-To: <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1818112850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -44,6 +44,49 @@ let
> [...]
> +
> +      validMinorVersions =
> +        if patternIndex == 0
> +        then []
> +        else (lib.elemAt versionPatterns (patternIndex - 1)).minor;
> +
> +      correctMinorVersion = lib.elem minorVersion validMinorVersions;
> +      notNewerThanNixpkgs = lib.versionAtLeast trivial.release version;

Why do we have to play this game instead of just listing all previous versions?
