From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Fri, 20 Jun 2025 15:09:39 +0000
Message-ID: <417804.c2991975285@nixpkgs.nixlore.dev>
In-Reply-To: <417804@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#issuecomment-2991975285
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for commenting @nikstur. Indeed there are at least 9 usages of `kbd` binaries in Nixpkgs that are relevant:

```
$ git grep -w 'kbd}'/bin
nixos/modules/config/console.nix:              "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
nixos/modules/config/console.nix:              "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
nixos/tests/kbd-setfont-decompress.nix:    assert machine.succeed("PATH= ${pkgs.kbd}/bin/setfont font.psf.gz  2>&1") == ""
nixos/tests/kbd-setfont-decompress.nix:    assert machine.succeed("PATH= ${pkgs.kbd}/bin/setfont font.psf.bz2 2>&1") == ""
nixos/tests/kbd-setfont-decompress.nix:    assert machine.succeed("PATH= ${pkgs.kbd}/bin/setfont font.psf.xz  2>&1") == ""
nixos/tests/kbd-setfont-decompress.nix:    assert machine.succeed("PATH= ${pkgs.kbd}/bin/setfont font.psf.zst 2>&1") == ""
nixos/tests/kbd-update-search-paths-patch.nix:    command = "${pkgs.kbd}/bin/setfont ter-112n 2>&1"
pkgs/os-specific/linux/systemd/default.nix:      (lib.mesonOption "loadkeys-path" "${kbd}/bin/loadkeys")
pkgs/os-specific/linux/systemd/default.nix:      (lib.mesonOption "setfont-path" "${kbd}/bin/setfont")
```

And 3 of these binaries - `setfont`, `loadkeys` & `kbd_mode` are required in `console.nix` and `systemd` which are pulled in every system. Meaning a dedicated output just for `unicode` scripts is a better idea - achieving the main goal of this PR, and it is now implemented.
