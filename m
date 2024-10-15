From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.18.0 -> 5.21.0
Date: Tue, 15 Oct 2024 17:45:08 +0000
Message-ID: <348844.rc1801656906@nixpkgs.nixlore.dev>
In-Reply-To: <348844.patch.f1c5aa778511@nixpkgs.nixlore.dev>
References: <348844@nixpkgs.nixlore.dev> <348844.patch.f1c5aa778511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348844#discussion_r1801656906
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -33,21 +32,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      "postgres-native-tls-0.5.0" = "sha256-UYPsxhCkXXWk8yPbqjNS0illwjS5mVm3Z/jFwpVwqfw=";
> +      "postgres-native-tls-0.5.0" = "sha256-4CftieImsG2mBqpoJFfyq0R2yd2EyQX4oddAwyXMDZc=";
> +      "mongodb-3.0.0" = "sha256-1WQgY0zSZhFjt1nrLYTUBrpqBxpCCgKRSeGJLtkE6pw=";
>      };
>    };
>  
> -  nativeBuildInputs = [ pkg-config git ];
> +  nativeBuildInputs = [ pkg-config ];

`git` was removed because it wasn't usable for what the build scripts were trying to do (running `git rev-parse HEAD`). It used to silently fail before https://github.com/prisma/prisma-engines/pull/4986 and store an empty string instead of the commit hash, now it fails with a build error, so we make use of the `GIT_HASH` env var introduced in https://github.com/prisma/prisma-engines/pull/4992 instead.
