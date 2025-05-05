From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter332: init at 3.32.0-0.3.pre
Date: Mon, 05 May 2025 05:38:35 +0000
Message-ID: <401583.rc2072864587@nixpkgs.nixlore.dev>
In-Reply-To: <401583.patch.3781a682a9e2@nixpkgs.nixlore.dev>
References: <401583@nixpkgs.nixlore.dev> <401583.patch.3781a682a9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401583#discussion_r2072864587
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
> @@ -78,6 +78,9 @@ runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
>        mkdir "$FLUTTER_ROOT/bin/cache/dart-sdk"
>        lndir -silent '${flutter'}/bin/cache/dart-sdk' "$FLUTTER_ROOT/bin/cache/dart-sdk"
>      ''
> +    + lib.optionalString (lib.versionAtLeast flutter'.version "3.32") ''

Please add a comment explaining why this is necessary.
