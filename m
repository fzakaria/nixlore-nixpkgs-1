From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 10:16:54 +0000
Message-ID: <262789.rc1368439783@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1367968444@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1367968444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368439783
X-GitHub-Login: hacker1024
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

It can happen if one uses a local checkout of the Flutter as the source without filtering the .git directory.
