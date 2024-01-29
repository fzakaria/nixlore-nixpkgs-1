From: "andreivolt" <andreivolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Mon, 29 Jan 2024 09:31:05 +0000
Message-ID: <284327.rc1469304496@nixpkgs.nixlore.dev>
In-Reply-To: <284327.rc1468919267@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.rc1468919267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1469304496
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub, buildPythonApplication }:
> +
> +buildPythonApplication rec {

Initially I copied what the `[spotify-cli-linux`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/spotify-cli-linux/default.nix) package did, I've now looked into packages that build with `python3.pkgs.buildPythonApplication` and the first one I found is also listed in `all-packages.nix`.

I'll follow your suggestion but how certain are you that it's the correct way? Why should this package, be under the `pythonPackages` namespace, and not at the top level like `spotify-cli-linux`?

Also, what about the placement in the `pkgs/by-name` hierarchy? Is it this new? Perhaps `spotify-cli-linux` should also be there? This is a bit confusing, and I want to understand, if you have any pointers!
