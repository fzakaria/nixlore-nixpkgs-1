From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Sat, 11 Nov 2023 17:19:28 +0000
Message-ID: <264454.rc1390256219@nixpkgs.nixlore.dev>
In-Reply-To: <264454.rc1382346819@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.rc1382346819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1390256219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    let
> +      BUILD_PATH = "github.com/safing/portbase/info";
> +      BUILD_COMMIT = "v${version}";
> +      BUILD_USER = "nixpkgs";
> +      BUILD_HOST = "hydra";
> +      BUILD_DATE = "31.10.2023";
> +      BUILD_SOURCE = src.gitRepoUrl;
> +      BUILD_BUILDOPTIONS = "";

Additionally, usually derivation variables such as this `ldflags` array is set after the `src` and `version`. This makes the update diffs smaller, since the hash and the version string changes are close to each other.
