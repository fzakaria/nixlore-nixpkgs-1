From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.videoclip: init at 0-unstable-2024-03-08
Date: Wed, 01 May 2024 10:46:09 +0000
Message-ID: <269272.rc1586164517@nixpkgs.nixlore.dev>
In-Reply-To: <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev> <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272#discussion_r1586164517
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
> @@ -0,0 +1,58 @@
> [...]
> +, curl
> +, xclip
> +, wl-clipboard
> +, stdenv
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "videoclip";
> +  version = "unstable-2023-11-01";

New [nixpkgs convention](https://github.com/NixOS/nixpkgs/blob/cb89165fb9a5e80a05356af4d75ed826d7d417e0/pkgs/README.md#package-naming) would be
```suggestion
  version = "0-unstable-2023-11-01";
```

This would impact the hash as well, so after rebasing on (or merging in) the current version of nixpkgs, just run the `updateScript` like so:
```
nix-shell maintainers/scripts/update.nix --argstr package mpvScripts.videoclip
```
