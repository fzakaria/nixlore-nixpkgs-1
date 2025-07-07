From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pub2nix.generators.linkPackageConfig: set languageVersion for root package
Date: Mon, 07 Jul 2025 13:13:05 +0000
Message-ID: <422970.rc2190053766@nixpkgs.nixlore.dev>
In-Reply-To: <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
References: <422970@nixpkgs.nixlore.dev> <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422970#discussion_r2190053766
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
> @@ -71,7 +72,16 @@ let
>            runHook preInstall
>  
>            packageName="$(yq --raw-output .name pubspec.yaml)"
> -          jq --arg name "$packageName" '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/" }]' '${packageConfig}' > "$out"
> +          languageConstraint="${pubspecLock.sdks.dart}"
> +          if [[ "$languageConstraint" =~ ^[[:space:]]*(\^|>=|>)?[[:space:]]*([[:digit:]]+\.[[:digit:]]+)\.[[:digit:]]+.*$ ]]; then

Rewritten in the regex style that I know, I **think** this is `^\s*(^|>=|>)?\s*(\d+\.\d+)\.\d+.*$` -- which means you group on the constraint operator (that's `BASH_REMATCH[1]`) and the first two digits of the version (that's `BASH_REMATCH[2]`) while requiring that version contain three digits.

My "make it simpler" suggestion would be to do this matching in Nix, since `pubspecLock` is a Nix expression. See `builtins.match`.
