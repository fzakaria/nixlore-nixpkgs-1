From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Mon, 28 Oct 2024 16:04:51 +0000
Message-ID: <351158.rc1819340333@nixpkgs.nixlore.dev>
In-Reply-To: <351158.rc1818112850@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.rc1818112850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1819340333
X-GitHub-Login: tilpner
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

The intention was to avoid adding yet another place that needs to be changed when a new release is cut (just when the release schedule changes). It was neater before I added pre-16 releases with less regularity.
