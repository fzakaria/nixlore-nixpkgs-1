From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implicit attribute defaults/overrides inside package definition
Date: Mon, 11 Dec 2023 13:01:04 +0000
Message-ID: <273534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273534
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, in order to override a package's arguments in order to i.e. pin a version of a library, you must do so at the `callPackage` location, usually `all-packages.nix`. This has a few issues:

* all-packages is *huge*
  * Easy to run into conflicts
  * Chaotic/Confusing
  * Hard to work with (can crash some LSPs)
* Source of truth is split
  * It is no longer obvious from looking at a package definition file what its arguments are (they might be overridden)
  * Maintainers might forget/never now that overrides are in place (who here frequently looks inside all-packages for their packages?)
  * It just feels wrong to have this info in a separate place
* Requires explicit imports
  * Works against https://github.com/NixOS/rfcs/pull/140
  * The current workaround is to explicitly `callPackage` the by-name path in all-packages ([officially documented](https://github.com/NixOS/nixpkgs/blob/306b3a15bcab67a598ff4a97c319bdc736930310/pkgs/by-name/README.md#changing-implicit-attribute-defaults))

I've been a fan of explicit requirements; i.e. depending on `ffmpeg_5` rather than `ffmpeg` with an `ffmpeg = ffmpeg_5;` override in all-packages. This also has issues, the primary one being that overrides aren't stable anymore and are even less intuitive as you'd have to override i.e. `ffmpeg_5 = ffmpeg_6;`.

IMHO, the benefits outweighed the downsides as overrides aren't really a stable thing to begin with but I'd prefer to fix this issue "proper". In order to do that we must either put the package definition into all-packages (yeah, no) or put the overrides into package definitions.

This issue exists as a collection point for ideas on how to realise this.

Related discussion: https://github.com/NixOS/nixpkgs/issues/204303

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273534
