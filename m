From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flet-client-flutter: update to 0.22.1, fix update script to be fully automatic
Date: Wed, 15 May 2024 11:52:01 +0000
Message-ID: <310889.rc1601495571@nixpkgs.nixlore.dev>
In-Reply-To: <310889.rc1601240394@nixpkgs.nixlore.dev>
References: <310889@nixpkgs.nixlore.dev> <310889.rc1601240394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310889#discussion_r1601495571
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
> @@ -29,6 +33,13 @@ flutter.buildFlutterApplication rec {
> [...]
>    ];
>  
> +  pubspecSource = runCommand "pubspec.lock.json" {
> +      buildInputs = [ yq ];
> +      inherit (flet-client-flutter) src;
> +    } ''
> +    cat $src/client/pubspec.lock | yq > $out
> +  '';

Yes. Nice catch. Fixed.
