From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Mon, 15 Jul 2024 07:37:05 +0000
Message-ID: <324248.rc1677419571@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1676783311@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1676783311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1677419571
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,39 @@
> -{ stdenv, lib }:
> -{ version ? "11.1"
> -, allowHigher ? false
> -, xcodeBaseDir ? "/Applications/Xcode.app" }:
> +{ lib,
> +  stdenv,
> +  writeShellScriptBin }:
> +{ versions ? [ "14.3" "15.1" "15.2" "15.3" ], xcodeBaseDir ? "/Applications/Xcode.app" }:

I don't mind adding Xcode 11 to the list, as this is just a fallback when no version list is provided.
