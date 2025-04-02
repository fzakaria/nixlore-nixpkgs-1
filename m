From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Wed, 02 Apr 2025 06:37:30 +0000
Message-ID: <327978.c2771475776@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2771475776
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the same crate is included twice with the same version:
https://github.com/meilisearch/meilisearch/blob/v1.13.3/Cargo.lock#L394-L431
```
Unpacking to /nix/store/69fx0hw1g7z6mb70mlvakfy218pszbar-meilisearch-1.13.3-vendor/arroy-0.5.0
Copying to /nix/store/69fx0hw1g7z6mb70mlvakfy218pszbar-meilisearch-1.13.3-vendor/arroy-0.5.0
Traceback (most recent call last):
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 318, in <module>
    main()
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 314, in main
    subcommand_func()
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 306, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 263, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 202, in copy_and_patch_git_crate_subtree
    shutil.copytree(crate_tree, crate_out_dir, ignore_dangling_symlinks=True)
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/shutil.py", line 600, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/shutil.py", line 498, in _copytree
    os.makedirs(dst, exist_ok=dirs_exist_ok)
  File "<frozen os>", line 225, in makedirs
FileExistsError: [Errno 17] File exists: '/nix/store/69fx0hw1g7z6mb70mlvakfy218pszbar-meilisearch-1.13.3-vendor/arroy-0.5.0'
```
Not sure how cargo behaves in this case, but perhaps this could be considered a bug in fetchCargoVendor?

Edit: Either way, this seems to no longer be a problem in 1.14.0 which is already at rc2, so hopefully will release soon
