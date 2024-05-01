From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Wed, 01 May 2024 10:58:22 +0000
Message-ID: <264578.rc1586176697@nixpkgs.nixlore.dev>
In-Reply-To: <264578.r2033454574@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev> <264578.r2033454574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1586176697
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, yt-dlp }:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "mpv-youtube-chat";
> +  version = "unstable-2023-08-31";

New [nixpkgs convention](https://github.com/NixOS/nixpkgs/blob/cb89165fb9a5e80a05356af4d75ed826d7d417e0/pkgs/README.md#package-naming) would be
```suggestion
  version = "0-unstable-2023-08-31";
```

This would impact the hash as well.  If you rebase on (or merge in) the current version of nixpkgs, and define an [`updateScript`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript), it could do that automatically:
```
nix-shell maintainers/scripts/update.nix --argstr package mpvScripts.mpv-youtube-chat
```
