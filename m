From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] UNFLoader: init at 2.2
Date: Sun, 04 May 2025 18:03:52 +0000
Message-ID: <404168.rc2072674779@nixpkgs.nixlore.dev>
In-Reply-To: <404168.r2813527453@nixpkgs.nixlore.dev>
References: <404168@nixpkgs.nixlore.dev> <404168.r2813527453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404168#discussion_r2072674779
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unfloader/package.nix b/pkgs/by-name/un/unfloader/package.nix
> @@ -0,0 +1,55 @@
> +{lib, stdenv, fetchFromGitHub, ncurses, libftdi1, libusb1, pkg-config}:
> +
> +stdenv.mkDerivation rec {

lets uses `finalAttrs` to improve override flexibility:

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
- #315337
