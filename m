From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Tue, 29 Oct 2024 11:29:27 +0000
Message-ID: <351158.rc1820621349@nixpkgs.nixlore.dev>
In-Reply-To: <351158.rc1818112850@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.rc1818112850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1820621349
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

You can't be expected to read all the previous iterations of this PR :)

It's not just `.version`, as channels.nixos.org contains some versions that have never been in master/`.version`, so I included it if it appeared in either.
