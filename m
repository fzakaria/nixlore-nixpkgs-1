From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Wed, 26 Jun 2024 04:53:21 +0000
Message-ID: <288931.rc1654030377@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1652569976@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1652569976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1654030377
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "choose-gui";
> +  version = "1.3.1";
> +
> +  src = fetchurl {

I think I'm going to leave it as I have it now because it looks like the build process relies on some XCode tooling. I will investigate further tomorrow, though -- would probably be better to build the binary via Nix instead of relying on pre-built binaries.

Can `fetchFromGitHub` be used to to grab assets from a release?
