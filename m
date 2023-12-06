From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Wed, 06 Dec 2023 16:07:36 +0000
Message-ID: <271586.rc1417596668@nixpkgs.nixlore.dev>
In-Reply-To: <271586.patch.6bb53dd50731@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.patch.6bb53dd50731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1417596668
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -45,7 +45,7 @@ let
>      propagatedBuildInputs = lib.optional re2Support fb-re2
>        ++ lib.optional gitSupport pygit2
>        ++ lib.optional highlightSupport pygments;
> -    nativeBuildInputs = [ makeWrapper gettext installShellFiles ]
> +    nativeBuildInputs = [ makeWrapper gettext installShellFiles python3Packages.setuptools ]

I just worked on this as well(https://github.com/NixOS/nixpkgs/pull/271586/commits/8c501f4142f38cf5539c665a09e59a1984acf7a1), but this one seems to be the right fix.
