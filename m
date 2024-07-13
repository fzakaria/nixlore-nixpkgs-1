From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 10:07:12 +0000
Message-ID: <324248.rc1676800526@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1676783311@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1676783311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1676800526
X-GitHub-Login: toonn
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

It's not as if older versions of Xcode stop working when new versions are released, so at least older versions should be accepted.
