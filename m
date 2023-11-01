From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: fix building of empty unit files
Date: Wed, 01 Nov 2023 23:57:21 +0000
Message-ID: <264811.rc1379441855@nixpkgs.nixlore.dev>
In-Reply-To: <264811.rc1379435662@nixpkgs.nixlore.dev>
References: <264811@nixpkgs.nixlore.dev> <264811.rc1379435662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264811#discussion_r1379441855
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -20,7 +20,10 @@ in rec {
>        pkgs.runCommand "unit-${mkPathSafeName name}"
>          { preferLocalBuild = true;
>            allowSubstitutes = false;
> -          inherit (unit) text;
> +          # unit.text can be null. But variables that are null listed in
> +          # passAsFile are ignored by nix, resulting in no file being created,
> +          # making the mv operation fail.
> +          text = unit.text ? "";

Yes, you are very much right.
