From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Mon, 08 Jan 2024 18:36:30 +0000
Message-ID: <279545.rc1445127278@nixpkgs.nixlore.dev>
In-Reply-To: <279545.r1809769016@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.r1809769016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445127278
X-GitHub-Login: andersk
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

We need to pin this to the correct major version, to be bumped during updates. Electron makes breaking API changes in major versions fairly regularly.

Indeed, this doesn’t work with the current `electron == electron_28`. The inner webviews fail to load with errors like `Message REMOTE_RENDERER_CALLBACK sent by unexpected WebContents (undefined)`.

`electron_25` is EOL now, so I’ll work on making a new upstream release with a newer Electron. (At the time of the last release, we were blocked by electron/electron#39775.)
