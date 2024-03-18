From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift for aarch64
Date: Mon, 18 Mar 2024 16:52:09 +0000
Message-ID: <295322.c2004441996@nixpkgs.nixlore.dev>
In-Reply-To: <295322@nixpkgs.nixlore.dev>
References: <295322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295322#issuecomment-2004441996
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that my personal package does not build either.
Maybe it's because of swift itself or swiftpm?

https://github.com/natsukium/nur-packages/blob/a6cdb433c05da1535707d91247701dae91402763/pkgs/bclm/default.nix
```
❯ nom build .#bclm
this derivation will be built:
  /nix/store/5fydm8ymavd5xf6kzaf8pzp7c1vyzixj-bclm-0.1.0.drv
bclm> building '/nix/store/5fydm8ymavd5xf6kzaf8pzp7c1vyzixj-bclm-0.1.0.drv'
bclm> Running phase: unpackPhase
bclm> unpacking source archive /nix/store/flpabhsb1drhc20hlbxy0gdz0nfiy7wn-source
bclm> source root is source
bclm> Running phase: patchPhase
bclm> Running phase: updateAutotoolsGnuConfigScriptsPhase
bclm> Running phase: configurePhase
bclm> Running phase: buildPhase
bclm> build flags: -j 8 -c release
bclm> TSCUtility/Triple.swift:215: Fatal error: Failed to parse target info (malformed).
bclm> Raw compiler output: 
bclm> /nix/store/ghp1m1i27yyqfys8i6ilpcq7mrpy7848-swiftpm-5.8/nix-support/setup-hook: line 2: 63542 Trace/BPT trap: 5       TERM=dumb swift-build "${flagsArray[@]}"
error: builder for '/nix/store/5fydm8ymavd5xf6kzaf8pzp7c1vyzixj-bclm-0.1.0.drv' failed with exit code 133;
```
