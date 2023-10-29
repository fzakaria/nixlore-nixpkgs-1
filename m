From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 16:48:26 +0000
Message-ID: <264148.rc1375471928@nixpkgs.nixlore.dev>
In-Reply-To: <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev> <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#discussion_r1375471928
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
> @@ -0,0 +1,141 @@
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib

This file contains a builder, and builders are normally located in `pkgs/build-support`, so that they are available for everyone who needs to create packages based on this technology.

Introducing a builder is a quite significant change, as it impacts so many people which will use them to package software in the future. I believe this warrants its own PR. I think you should split it up, and try getting the builder PR merged first.
