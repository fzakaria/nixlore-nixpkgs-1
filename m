From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pub2nix.generators.linkPackageConfig: set languageVersion for root package
Date: Mon, 07 Jul 2025 13:04:30 +0000
Message-ID: <422970.rc2190019774@nixpkgs.nixlore.dev>
In-Reply-To: <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
References: <422970@nixpkgs.nixlore.dev> <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422970#discussion_r2190019774
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
> @@ -49,6 +49,7 @@ let
>    # Adds the root package to a dependency package_config.json file from pub2nix.
>    linkPackageConfig =
>      {
> +      pubspecLock,

unrelated to this PR, but this build helper really wants to use `extendMkDerivation` to support overrides better. Take a look at [the docs](https://noogle.dev/f/lib/extendMkDerivation) or at an example PR like https://github.com/NixOS/nixpkgs/pull/415870 for more.
