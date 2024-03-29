From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 29 Mar 2024 13:49:58 +0000
Message-ID: <299622.rc1544539749@nixpkgs.nixlore.dev>
In-Reply-To: <299622.rc1543834029@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.rc1543834029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1544539749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -178,10 +181,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = gitUpdater {
> -    url = "https://gitlab.kitware.com/cmake/cmake.git";
> -    rev-prefix = "v";
> -    ignoredVersions = "-"; # -rc1 and friends
> +  passthru = {
> +    tests =
> +      let
> +        shellcheckBashSourceFile =

Well, why are you adding these tests?

Usually what I expect from a test in `passthru.tests` is that it fails (with a loud scream) when an update is going to break something.

The typical example is `live555`: it can possibly compile and run fine, but it is a dependency of `vlc`. 
If the API of live555 changes and vlc does not catch this change, then it is not recommended to merge a new live555.
Then we added vlc as passthru.tests of live555.

On the other hand, the tests you added here do nothing besides linting our own code.
It merely checks if we did a good job writing our own shell script utilities.

And it is unlikely these scripts will ever change - maybe it will happen only when a new release of cmake exposes new functionalities (and/or removes some).

That being said, these tests do not look so useful. When a new release of cmake arrives, my last concern is if the setup hook code still shell-checks.
