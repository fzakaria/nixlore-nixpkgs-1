From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Mon, 22 Dec 2025 01:23:49 +0000
Message-ID: <347150.c3679910913@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-3679910913
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! This was [fixed in Kicad 9.0.6](https://gitlab.com/kicad/code/kicad/-/merge_requests/2320) around 2 months ago and nixpkgs' kicad version was [updated to 9.0.6](https://nixpkgs-tracker.ocfox.me/?pr=473055) just 6 hours ago. Now when the default symbol/fp libraries are copied from the installation dir on startup, they are made writable. Old installations can be fixed by pressing "Reset Libraries" in the "Manage Symbol/Footprint Libraries..." dialog.

I've confirmed this fix by installing kicad from nixpkgs/master (warning, not cached yet so compiles all 2000+ CXX files from source, took ~15min for me):
```nix
inputs.nixpkgs-kicad.url = "github:nixos/nixpkgs/13047f59f4e0766f4ea8b0135e86c88f3af04455";
```
```nix
home.packages = [
    (inputs.nixpkgs-kicad.legacyPackages.${pkgs.stdenv.hostPlatform.system}.kicad)
]
```

This can now be closed (track the kicad update PR merging progress [here](https://nixpkgs-tracker.ocfox.me/?pr=473055))
