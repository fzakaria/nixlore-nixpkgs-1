From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Mon, 24 Mar 2025 07:53:26 +0000
Message-ID: <389204.c2747200595@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2747200595
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://github.com/NixOS/nixpkgs/issues/392552#issuecomment-2747165541, I bisected a build failure of `tectonic` to https://github.com/NixOS/nixpkgs/pull/386191. Here `tectonic`  attempts to replace `gcc` with `clang`, and it seems the `setEnv` introduced in https://github.com/NixOS/nixpkgs/pull/386191 breaks this (with `gcc` used again).

https://github.com/NixOS/nixpkgs/blob/1e5b653dff12029333a6546c11e108ede13052eb/pkgs/by-name/te/tectonic-unwrapped/package.nix#L24-L28

We have an independent fix in https://github.com/NixOS/nixpkgs/pull/392621 and it seems even when `clang` is used the build failure still happens (see https://github.com/NixOS/nixpkgs/issues/392552#issuecomment-2747165541), so maybe this is not terribly related. Just putting this here because it seemed relevant.
