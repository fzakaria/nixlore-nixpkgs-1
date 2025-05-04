From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sun, 04 May 2025 16:05:34 +0000
Message-ID: <400458.rc2072653171@nixpkgs.nixlore.dev>
In-Reply-To: <400458.rc2072649838@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev> <400458.rc2072649838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#discussion_r2072653171
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -364,7 +364,7 @@ let
>              homepage
>              mainProgram
>              license
> -            maintainers

Yes, that is exactly what I mean; this treewide didn't break `neovim`, your mixing of Nixpkgs revisions did.

This issue is happening because your `neovim-unwrapped` is coming from `nixos-unstable`, and the wrapper file (`neovim`) is coming from `nixos-24.11`. When the stable file tries to inherit the `meta.maintianers` attribute from unstable file, it breaks, because it no longer exists in unstable, only in stable.

Please only use one revision of Nixpkgs at any given moment if you don't know exactly what packages you need to overlay.
