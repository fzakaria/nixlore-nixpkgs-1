From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: drop redundant `pin-to-gcc12-if-gcc13`
Date: Sat, 16 Mar 2024 03:35:47 +0000
Message-ID: <294800.rc1527047818@nixpkgs.nixlore.dev>
In-Reply-To: <294800.patch.421a10d6ecea@nixpkgs.nixlore.dev>
References: <294800@nixpkgs.nixlore.dev> <294800.patch.421a10d6ecea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294800#discussion_r1527047818
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -39,21 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-Wno-error=deprecated-copy"
> -    "-Wno-error=pessimizing-move"
> -    # Needed with GCC 12
> -    "-Wno-error=format-truncation"
> -    "-Wno-error=maybe-uninitialized"
> -  ] ++ lib.optionals stdenv.cc.isClang [
> -    "-Wno-error=unused-private-field"
> -    "-faligned-allocation"

I think `x86_64-darwin` still needs `"-faligned-allocation"`
