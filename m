From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 5.0.6 -> 5.0.9
Date: Thu, 09 Jan 2025 11:05:04 +0000
Message-ID: <367278.c2579856450@nixpkgs.nixlore.dev>
In-Reply-To: <367278@nixpkgs.nixlore.dev>
References: <367278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367278#issuecomment-2579856450
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bit of a tangent...but I wanted to apply an overlay for beekeeper so I could use the latest version on my computer...but since it uses the whole `let...in...appimageTools.wrapType2` thing, i _don't think_ `overrideAttrs` works?

more specifically:

```nix
# configuration.nix
nixpkgs.overlays = [
  # beekeeper is outdated: http://nixpk.gs/pr-tracker.html?pr=367278
  (final: prev: {
    beekeeper-studio = prev.beekeeper-studio.overrideAttrs {
      version = "5.0.9";
      hash = "";
    };
  })
];
```

doesn't get the newer version and complain about a hash mismatch. I found #345717, but not sure how to apply it to this situation...so I felt asking here might be best?

(i'd have gotten the hash for aarch64-linux, but i don't have one of those computers...you'd think it'd download it and at least spit the hash out with `nix-build -A beekeeper-studio --system aarch64-linux` but noooo, it needs an aarch64 computer to build the derivation)
