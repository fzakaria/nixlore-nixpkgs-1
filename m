From: "filipdutescu" <filipdutescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build tools: Add more arguments to `pkgs.ociTools.buildContainer`
Date: Wed, 06 Mar 2024 21:27:47 +0000
Message-ID: <293849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293849
X-GitHub-Login: filipdutescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use the helper from `pkgs.ociTools.buildContainer` to build my OCI images, but I am missing various features that the `pkgs.dockerTools` have, without which it is very difficult to customise the final image. Ideally, but maybe it is more complex to be done at the moment, an `pkgs.ociTools.buildLayeredContainer` would be very great to have. 

## Proposal

I would really appreciate it if it would be possible to add some of the `pkgs.dockerTools.buildImage` or `pkgs.dockerTools.buildLayeredImage` function has, such as:

`name` (String)

: The name of the generated image.

`tag` (String or Null; _optional_)

: Tag of the generated image.
  If `null`, the hash of the nix derivation will be used as the tag.

 _Default value:_ `null`.

`fromImage` (Path or Null; _optional_)

: The repository tarball of an image to be used as the base for the generated image.
  It must be a valid OCI image, such as one exported by `podman image save`, or another image built with the `ociTools` utility functions.
  This can be seen as an equivalent of `FROM fromImage` in a `Containerfile`.
  A value of `null` can be seen as an equivalent of `FROM scratch`.

`extraCommands` (String; _optional_)

: A bash script that will run before the layer created by `buildContainer` is finalised.
  The script will be run on some (opaque) working directory which will become `/` once the layer is created.
  This is similar to `runAsRoot`, but the script specified in `extraCommands` is **not** run as root, and does not involve creating a VM.
  It is simply run as part of building the derivation that outputs the layer created by `buildContainer`.

  _Default value:_ `""`.

`config` (Attribute Set or Null; _optional_)

: Used to specify the configuration of the containers that will be started off the generated image.
  Must be an attribute set, with each attribute as listed in the OCI Specification.

 _Default value:_ `null`.

All options where taken from [doc/build-helpers/images/dockertools.section.md](https://github.com/NixOS/nixpkgs/blob/d38d9a37f4cc311e13b2787f7e52a06f55a85da7/doc/build-helpers/images/dockertools.section.md).

---

Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293849
