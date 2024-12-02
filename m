From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: orca-slicer-2.2.0
Date: Mon, 02 Dec 2024 23:52:00 +0000
Message-ID: <360342.c2513216439@nixpkgs.nixlore.dev>
In-Reply-To: <360342@nixpkgs.nixlore.dev>
References: <360342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360342#issuecomment-2513216439
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkliman @Rijndael1998  The fix hasn't been merged into the nixos-unstable branch yet: https://nixpk.gs/pr-tracker.html?pr=360219

However it is available in nixpkgs-unstable and nixos-unstable-small, and if you use flakes you can add one of those branches as a flake input and then do something like this for a quick fix:
```nix
# Use an overlay to replace all instances of orca-slicer
nixpkgs.overlays = [
  (final: prev: { orca-slicer = inputs.nixos-unstable-small.legacyPackages.${prev.system}.orca-slicer; })
];
# Or just install the package directly:
# inputs.nixos-unstable-small.legacyPackages.${pkgs.system}.orca-slicer
```

I don't know the non-flakes method of the top of my head but the fix should be in nixos-unstable soon I would hope? No idea about stable.
