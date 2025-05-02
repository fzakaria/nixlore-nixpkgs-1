From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 02 May 2025 13:20:29 +0000
Message-ID: <387337.c2847188570@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2847188570
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [cargo lock](https://raw.githubusercontent.com/pop-os/cosmic-applibrary/cec630b462e149f42a227fd38dee2d0b5658ab06/Cargo.lock) in the wild that has duplicated dependencies and changes in this pr don't fix it. I assume it's because duplicated depencency also uses same git revision.

Nix file
```nix
{
  nixpkgs ? builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/05c2c0fe38a362c3a27b45c85f0732acae693a6e.tar.gz";
    sha256 = "sha256-pAJAPMVlkxGUBsW0zO9mQFWXDmtCgS8M+KuhOh7rPAs=";
  },
  pkgs ? import (nixpkgs) {
    config = {};
    overlays = [];
  },
}:

let
  inherit (pkgs) rustPlatform fetchFromGitHub;
in

rustPlatform.fetchCargoVendor {
  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-applibrary";
    rev = "cec630b462e149f42a227fd38dee2d0b5658ab06";
    hash = "sha256-RXwf+JnP8ft+ELgPuPiNrWcKMnP2JNdhHw9tlm/CpoA=";
  };
  name = "vendor";
  hash = "sha256-NZh6KLukE31oAmCG0Qy5u8NPunjrHJ+3tUiw4kdI0y4=";
}
```
Error
```
Traceback (most recent call last):
  File "/nix/store/wmxh47lxmrga193iaacw1s6df5la0z44-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 327, in <module>
    main()
  File "/nix/store/wmxh47lxmrga193iaacw1s6df5la0z44-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 323, in main
    subcommand_func()
  File "/nix/store/wmxh47lxmrga193iaacw1s6df5la0z44-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 315, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wmxh47lxmrga193iaacw1s6df5la0z44-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 265, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
  File "/nix/store/wmxh47lxmrga193iaacw1s6df5la0z44-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 202, in copy_and_patch_git_crate_subtree
    shutil.copytree(crate_tree, crate_out_dir, ignore_dangling_symlinks=True)
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/shutil.py", line 600, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/shutil.py", line 498, in _copytree
    os.makedirs(dst, exist_ok=dirs_exist_ok)
  File "<frozen os>", line 225, in makedirs
FileExistsError: [Errno 17] File exists: '/nix/store/xm8g8zkzbnaa83wx698z58g053vya21n-vendor-vendor/git-e838616813470aa6a108ede07ab8e6050b68a5a6/cosmic-config-0.1.0'
```
