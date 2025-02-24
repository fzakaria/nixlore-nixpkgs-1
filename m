From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixi: 0.40.3 -> 0.42.1
Date: Mon, 24 Feb 2025 07:13:40 +0000
Message-ID: <383075.c2677593424@nixpkgs.nixlore.dev>
In-Reply-To: <383075@nixpkgs.nixlore.dev>
References: <383075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383075#issuecomment-2677593424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo deps derivation fails with:
```
Traceback (most recent call last):
  File "/nix/store/9xbxm5bd2b45d450cs46h3hiakd484q1-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 318, in <module>
    main()
  File "/nix/store/9xbxm5bd2b45d450cs46h3hiakd484q1-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 314, in main
    subcommand_func()
  File "/nix/store/9xbxm5bd2b45d450cs46h3hiakd484q1-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 306, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9xbxm5bd2b45d450cs46h3hiakd484q1-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 263, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
  File "/nix/store/9xbxm5bd2b45d450cs46h3hiakd484q1-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 202, in copy_and_patch_git_crate_subtree
    shutil.copytree(crate_tree, crate_out_dir)
  File "/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/shutil.py", line 600, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/lib/python3.12/shutil.py", line 498, in _copytree
    os.makedirs(dst, exist_ok=dirs_exist_ok)
  File "<frozen os>", line 225, in makedirs
FileExistsError: [Errno 17] File exists: '/nix/store/h25ryr9mghs6h5k69qlp90s5y45hc76w-pixi-0.41.3-vendor/version-ranges-0.1.1'
```
Maybe the upstream `Cargo.lock` or `Cargo.toml` is ill-formed.
