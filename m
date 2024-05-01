From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-notify-send: init at unstable-2020-02-24
Date: Wed, 01 May 2024 10:16:08 +0000
Message-ID: <288176.rc1586134471@nixpkgs.nixlore.dev>
In-Reply-To: <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
References: <288176@nixpkgs.nixlore.dev> <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288176#discussion_r1586134471
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
> @@ -0,0 +1,37 @@
> [...]
> +, buildLua
> +, fetchFromGitHub
> +, fetchpatch
> +, libnotify }:
> +
> +buildLua rec {
> +  pname = "mpv-notify-send";
> +  version = "unstable-2020-02-24";

New [nixpkgs convention](https://github.com/NixOS/nixpkgs/blob/cb89165fb9a5e80a05356af4d75ed826d7d417e0/pkgs/README.md#package-naming) would be
```suggestion
  version = "0-unstable-2020-02-24";
```
This would affect the hash, so running the autoupdater would be easiest... once you add an [`updateScript`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript) (tip: `unstableGitUpdater` seems most appropriate here)
