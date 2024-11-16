From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Sat, 16 Nov 2024 07:10:52 +0000
Message-ID: <356385.c2480458918@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2480458918
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to [migrate](https://github.com/JohnRTitor/nixpkgs/commit/0b2aaecd825984f50ab1ef9d57584786b948d5fa) the cosmic packages like https://github.com/NixOS/nixpkgs/blob/e2b0cccf5508f35c234ab79dc29c471e60825d7c/pkgs/by-name/co/cosmic-applets/package.nix#L28 . But some of them failed, could you check @TomaSajt ?
```
       > Unpacking to /nix/store/2qzby0ikws1xcach4ckvlq4bi7268y4w-cosmic-applets-1.0.0-alpha.1-vendor/i18n-embed-fl-0.6.7
       > Unpacking to /nix/store/2qzby0ikws1xcach4ckvlq4bi7268y4w-cosmic-applets-1.0.0-alpha.1-vendor/i18n-embed-fl-0.8.0
       > Unpacking to /nix/store/2qzby0ikws1xcach4ckvlq4bi7268y4w-cosmic-applets-1.0.0-alpha.1-vendor/i18n-embed-impl-0.8.3
       > Unpacking to /nix/store/2qzby0ikws1xcach4ckvlq4bi7268y4w-cosmic-applets-1.0.0-alpha.1-vendor/iana-time-zone-0.1.60
       > Unpacking to /nix/store/2qzby0ikws1xcach4ckvlq4bi7268y4w-cosmic-applets-1.0.0-alpha.1-vendor/iana-time-zone-haiku-0.1.2
       > Traceback (most recent call last):
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 285, in <module>
       >     main()
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 281, in main
       >     subcommand_func()
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 273, in <lambda>
       >     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
       >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 230, in create_vendor
       >     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 167, in copy_and_patch_git_crate_subtree
       >     crate_manifest_path = find_crate_manifest_in_tree(git_tree, crate_name)
       >                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/d9ry6ifpm48hlsgs5xa6j1k1n11akbwf-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 163, in find_crate_manifest_in_tree
       >     raise Exception(f"Couldn't find manifest for crate {crate_name} inside {tree}.")
       > Exception: Couldn't find manifest for crate iced inside /nix/store/vqnd8w9d64flfvmmpi0l4z0p33098hpy-cosmic-applets-1.0.0-alpha.1-vendor-staging/git/4f77edd249e1c9cd525232050cec00c752ce7860.
       For full logs, run 'nix log /nix/store/ffcs6ds7s69rnq823r044h6ssxpd8fwb-cosmic-applets-1.0.0-alpha.1-vendor.drv'.
```
