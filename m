From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: un-decimate
Date: Wed, 30 Oct 2024 12:30:11 +0000
Message-ID: <352004.rc1822524465@nixpkgs.nixlore.dev>
In-Reply-To: <352004.rc1820522676@nixpkgs.nixlore.dev>
References: <352004@nixpkgs.nixlore.dev> <352004.rc1820522676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352004#discussion_r1822524465
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -45,23 +45,157 @@ let
>        '')
>      ] ++ extraPkgs pkgs;
>  
> -    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
>      multiPkgs = pkgs: with pkgs; [

The trouble is that the new shorter list relies on including the closures which is what's at least partially broken.

We could go and manually sort out the tree of deps for the minimal packages but that's error prone and this will be reverted anyways sometime in the 25.05 cycle when we're reasonably sure that includeClosures works as expected.
