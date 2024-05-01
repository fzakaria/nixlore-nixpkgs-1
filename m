From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.manga-reader: init at unstable-2024-03-17
Date: Wed, 01 May 2024 10:03:28 +0000
Message-ID: <298932.rc1586122445@nixpkgs.nixlore.dev>
In-Reply-To: <298932.patch.82f4bbd46fec@nixpkgs.nixlore.dev>
References: <298932@nixpkgs.nixlore.dev> <298932.patch.82f4bbd46fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298932#discussion_r1586122445
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, unstableGitUpdater, buildLua }:
> +
> +buildLua rec {
> +  pname = "manga-reader";
> +
> +  version = "unstable-2024-03-17";

New [nixpkgs convention](https://github.com/NixOS/nixpkgs/blob/cb89165fb9a5e80a05356af4d75ed826d7d417e0/pkgs/README.md#package-naming) would be
```suggestion
  version = "0-unstable-2024-03-17";
```

This would impact the hash as well, so after rebasing on (or merging in) the current version of nixpkgs, just run the `updateScript` like so:
```
nix-shell maintainers/scripts/update.nix --argstr package mpvScripts.manga-reader
```
