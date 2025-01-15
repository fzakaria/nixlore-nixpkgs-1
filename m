From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Wed, 15 Jan 2025 15:16:43 +0000
Message-ID: <373754.rc1916838465@nixpkgs.nixlore.dev>
In-Reply-To: <373754.rc1915402917@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.rc1915402917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1916838465
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "stalwart-cli";
> +  version = "0.11.1";
> +
> +  src = fetchFromGitHub {

Closing this PR would be the best thing if it doesnt discourage you.


In the all package directory each package is defined with a callPackage function call
Some of those are automagically defined when they have a package.nix file in the by-name directory.

You can however define it manually if you need.

So the steps to do would be
- modify the existing package to accept an overridable attribute for rust flags
- add a new entry in the all-packages.nix file with a callPackage with an argument that overrides the rustflags attribute

Let me know if anything
