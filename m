From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 16 Aug 2024 08:35:46 +0000
Message-ID: <329455.rc1719540880@nixpkgs.nixlore.dev>
In-Reply-To: <329455.rc1711365457@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev> <329455.rc1711365457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#discussion_r1719540880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -10,29 +10,34 @@
> [...]
>    nativeBuildInputs = [
>      gobject-introspection
>      wrapGAppsHook3
> -  ];
> -  propagatedBuildInputs = [
> -    pygobject3
>      graphviz
>      gtk3

> How can I observe this to be incorrect?

Usually this is a matter of common sense. You gain this experience by knowing the role of the different dependencies after a while contributing Nixpkgs.

> Would this only prove problematic on cross compilation?

Yes, probably.

> Should I test packages by cross compiling them?

Not necessarily, as good reviewers should spot these issues. However if you are not sure, for simple packages like this it can be a good idea.

You can also try to figure this out yourself by reading the docs:

https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview
