From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 10:19:31 +0000
Message-ID: <262789.rc1368444014@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1368369375@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1368369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368444014
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix

`fetch-artifacts.nix` is responsible for generating a fixed-output derivation. This should do as little as possible, to keep the hashes stable. The output contents cannot reference any Nix store paths.

`prepare-artifacts.nix` patches the prebuilt artifacts so that they are actually usable. It changes their directory structure, and it extended with more complex steps - for example, the Linux artifact derivation adds `gtk3` as a `buildInput` for `patchelf`. `prepare-artifacts.nix` can be changed in the future without worrying about updating any hashes.
