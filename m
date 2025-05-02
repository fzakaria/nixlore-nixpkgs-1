From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Fri, 02 May 2025 20:14:11 +0000
Message-ID: <403721.rc2072102392@nixpkgs.nixlore.dev>
In-Reply-To: <403721.patch.a01b51d00b94@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.patch.a01b51d00b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2072102392
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

There are two ways to go about this:
1. Move the generic builder to `pkgs/build-support` and turn it into a function (like `buildTeleportPackage`) and have separate `package.nix` files for each version in `by-name` that input the necessary information into the generic builder.

**OR**

2. Have `teleport` be the latest version of the package in `by-name`, and `overrideAttrs` it in separate `package.nix` files for each version in `by-name`.
