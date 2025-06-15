From: "BardMoon" <BardMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-tkg
Date: Sun, 15 Jun 2025 07:33:50 +0000
Message-ID: <287189.c2973562012@nixpkgs.nixlore.dev>
In-Reply-To: <287189@nixpkgs.nixlore.dev>
References: <287189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287189#issuecomment-2973562012
X-GitHub-Login: BardMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tkg, but this is my Xanmod Bore setup.

```nix
specialisation = {
  xanmod-bore.configuration = {
    boot = {
      loader.grub.configurationName = "Xanmod Bore";
      kernelPackages = pkgs.linuxPackages_xanmod_latest;
      kernelPatches = let
        patches_source = pkgs.fetchFromGitHub {
          owner = "micros24";
          repo = "linux-xanmod-bore";
          rev = "cdea412ab5fbe5d31d6068e911f6ea03e4616b66";
          hash = "sha256-2hk6ESmGOJ4P0kKdV9/L4mxsOdbQI+ooGM/jJ7BFg7w=";
        };
      in [
        # https://github.com/micros24/linux-xanmod-bore
        { patch = "${patches_source}/0001-bore.patch"; }
        { patch = "${patches_source}/0002-sched-fair-Prefer-full-idle-SMT-cores.patch"; }
        { patch = "${patches_source}/0003-glitched-cfs.patch"; }
        { patch = "${patches_source}/0004-glitched-eevdf-additions.patch"; }
        { patch = "${patches_source}/0005-o3-optimization.patch"; }
      ];
    };
  };
};
```
