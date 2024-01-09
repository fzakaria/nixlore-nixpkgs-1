From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Tue, 09 Jan 2024 00:18:25 +0000
Message-ID: <279545.rc1445502629@nixpkgs.nixlore.dev>
In-Reply-To: <279545.rc1445127278@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.rc1445127278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445502629
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip/default.nix b/pkgs/applications/networking/instant-messengers/zulip/default.nix
> @@ -1,36 +1,70 @@
>  { lib
> -, fetchurl
> -, appimageTools
> +, fetchFromGitHub
> +, buildNpmPackage
> +, electron

Ah, I thought I tested electron 28, but realised what happens is:
* I tested the package with an overlay, and since I'm on 23.11, it uses electron 27.
* I then prepared the PR and do `nix run .#zulip` -- this also works, but actually since now I have a zulip running in background it just opened the window and didn't launch a new instance.

I closed running zulip w/ electron 27 and relaunch electron 28 and indeed it's not compatible. Will pin to 27.
