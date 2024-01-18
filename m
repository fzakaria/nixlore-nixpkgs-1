From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mudlet: Fix build on darwin
Date: Thu, 18 Jan 2024 18:51:28 +0000
Message-ID: <281657.rc1457857455@nixpkgs.nixlore.dev>
In-Reply-To: <281657.patch.94b3f101bcc4@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev> <281657.patch.94b3f101bcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657#discussion_r1457857455
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -64,6 +65,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
>    };
>  
> +  patches = [
> +    ./darwin-AppKit.patch

Since you patched it upstream, could you use `fetchPatch` to get the patch from https://patch-diff.githubusercontent.com/raw/Mudlet/Mudlet/pull/7089.patch, so it's easier to see why it's there and that it can be removed in the future because it landed upstream? Otherwise lgtm.
