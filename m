From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: adopt and refactor
Date: Thu, 22 Feb 2024 19:43:52 +0000
Message-ID: <287918.rc1499846493@nixpkgs.nixlore.dev>
In-Reply-To: <287918.patch.719105a41315@nixpkgs.nixlore.dev>
References: <287918@nixpkgs.nixlore.dev> <287918.patch.719105a41315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287918#discussion_r1499846493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nv-codec-headers/default.nix b/pkgs/development/libraries/nv-codec-headers/default.nix
> @@ -1,22 +1,28 @@
> [...]
> -  version = "9.1.23.1";
> -
> -  src = fetchgit {
> -    url = "https://git.videolan.org/git/ffmpeg/nv-codec-headers.git";
> -    rev = "n${version}";
> -    sha256 = "1xfvb3mhz6wfx9c732888xa82ivaig903lhvvrqqzs31qfznsplh";
> +let
> +  make-nv-codec-headers = (import ./make-nv-codec-headers.nix) {

Shouldn't this file be called generic.nix or common.nix?
