From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Adds support for `aarch64-linux`
Date: Wed, 06 Dec 2023 08:52:07 +0000
Message-ID: <272432.rc1416938890@nixpkgs.nixlore.dev>
In-Reply-To: <272432.patch.60fd4b2aed0f@nixpkgs.nixlore.dev>
References: <272432@nixpkgs.nixlore.dev> <272432.patch.60fd4b2aed0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272432#discussion_r1416938890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,12 +1,24 @@
> -{ callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
> -  signal-desktop = {
> +{ callPackage, stdenv }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
> +  signal-desktop =
> +    let
> +      version = "6.40.0";

Can we either make seperate this into two version one for arm and for one x86 or have an update script that can bump both hashes? Signal updates very frequently and it's unclear if this third-party repo is able to keep up. Just now this would break my normal update procedure (nix-update).
