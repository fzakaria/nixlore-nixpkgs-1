From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 16 Apr 2025 04:24:54 +0000
Message-ID: <345265.rc2046012777@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1981493521@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1981493521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r2046012777
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./generic.nix { } rec {
> +  pname = "signal-desktop";
> +  dir = "Signal";
> +  version = "7.34.0";
> +  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";

Also, this is orthogonal to this PR. Maybe this PR aggravates the issue by multiplying the duplication, but this is clearly out of scope---any refactor of the new packages introduced in this PR would also necessarily apply to the current package definitions. And given this PR seems relatively controversial, tacking an uncontroversial refactor onto it seems backwards.
