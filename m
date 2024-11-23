From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Sat, 23 Nov 2024 05:46:42 +0000
Message-ID: <266274.r2456302311@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#pullrequestreview-2456302311
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix build github:nixos/nixpkgs/refs/pull/266274/merge#ufetch --no-link --print-out-paths
/nix/store/b0s1y3li207i9qnm6ayl06xkh479ljpw-ufetch-0.3
$ time nix run github:nixos/nixpkgs/refs/pull/266274/merge#ufetch

    \\   \\ //    rithvij@iron
   ==\\___\\/ //  OS:        25.05pre-git (Warbler)
     //    \\//   KERNEL:    Linux 6.6.62
  ==//      //==  UPTIME:    3:54
   //\\____//     PACKAGES:  3340
  // /\\   \\==   SHELL:     bash
    // \\   \\    DE:        KDE


real    0m0.576s
user    0m0.251s
sys     0m0.105s

# alpine-distrobox
$  /nix/store/b0s1y3li207i9qnm6ayl06xkh479ljpw-ufetch-0.3/bin/ufetch-alpine

        /\            rithvij@iron
       /  \           OS:        Alpine Linux
      / /\ \  /\      KERNEL:    Linux 6.6.62
     / /  \ \/  \     UPTIME:    3:57
    / /    \ \/\ \    PACKAGES:  383
   / / /|   \ \ \ \   SHELL:     bash
  /_/ /_|    \_\ \_\  DE:        KDE

# arch-distrobox
$ /nix/store/b0s1y3li207i9qnm6ayl06xkh479ljpw-ufetch-0.3/bin/ufetch-arch

        /\         rithvij@iron
       /  \        OS:        Arch Linux
      /\   \       KERNEL:    Linux 6.6.62
     /  __  \      UPTIME:    3 hours, 58 minutes
    /  (  )  \     PACKAGES:  230
   / __|  |__\\    SHELL:     bash
  /.`        `.\   DE:        KDE

$ gh pr checkout 266274
$ nix-build -E 'with import <nixpkgs> {}; let p = callPackage ./pkgs/by-name/uf/ufetch/package.nix {}; in p.override { osName = "arch"; full = false; }'
/nix/store/iv3sw1i7md8c78zvz0nvsbppapdxbdrf-ufetch-0.3

# arch-distrobox
$ /nix/store/iv3sw1i7md8c78zvz0nvsbppapdxbdrf-ufetch-0.3/bin/ufetch

        /\         rithvij@iron
       /  \        OS:        Arch Linux
      /\   \       KERNEL:    Linux 6.6.62
     /  __  \      UPTIME:    4 hours, 15 minutes
    /  (  )  \     PACKAGES:  230
   / __|  |__\\    SHELL:     bash
  /.`        `.\   DE:        KDE

```
I cheated using distrobox but it should be no different from the real distros.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
