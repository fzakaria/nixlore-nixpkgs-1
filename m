From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker example instructions only work for some images
Date: Thu, 02 May 2024 05:38:56 +0000
Message-ID: <308436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308436
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Instructions](https://github.com/NixOS/nixpkgs/blob/0024829c285c89ff24b064c1920e3ca86ea04e86/pkgs/build-support/docker/examples.nix#L1-L8):
```
# Examples of using the docker tools to build packages.
#
# This file defines several docker images. In order to use an image,
# build its derivation with `nix-build`, and then load the result with
# `docker load`. For example:
#
#  $ nix-build '<nixpkgs>' -A dockerTools.examples.redis
#  $ docker load < result
```
However, these instructions don't apply to some of the images. It looks like `"$(nix-build '<nixpkgs>' -A dockerTools.examples.bashNoTagStreamLayered)" | docker load` is the pattern for `streamLayeredImage`s.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308436
