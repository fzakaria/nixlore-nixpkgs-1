From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-mpv-shim: Updated build to follow recent master commit
Date: Tue, 15 Jul 2025 23:06:40 +0000
Message-ID: <425508.rc2208869369@nixpkgs.nixlore.dev>
In-Reply-To: <425508.patch.0399770512e3@nixpkgs.nixlore.dev>
References: <425508@nixpkgs.nixlore.dev> <425508.patch.0399770512e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425508#discussion_r2208869369
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
> @@ -22,18 +22,11 @@ buildPythonApplication rec {
>    src = fetchFromGitHub {
>      owner = "iwalton3";
>      repo = pname;
> -    tag = "v${version}";
> -    sha256 = "sha256-hUGKOJEDZMK5uhHoevFt1ay6QQEcoN4F8cPxln5uMRo=";
> +    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
> +    fetchSubmodules = false;

why is `fetchSubmodules = false` necessary? I didn't see any submodules in the upstream repo.
