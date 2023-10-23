From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 11:10:45 +0000
Message-ID: <262789.rc1368497794@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1367968444@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1367968444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368497794
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -34,55 +44,41 @@ let
> [...]
> -          mv .pub-cache "$PUB_CACHE"
> -        else
> -          echo 'ERROR: Failed to locate the Dart package cache required to build the Flutter tool.'
> -          exit 1
> +        # The flutter_tools package tries to run many Git commands. In most
> +        # cases, unexpected output is handled gracefully, but commands are never
> +        # expected to fail completely. A blank repository needs to be created.
> +        if [ ! -d .git ]; then

Then should we do something in that case? Or do we leave it up to the new source to make its .git reproducible?
I think it should remove any .git directory so that the derivation will always make its own.
