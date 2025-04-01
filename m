From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor does not correctly handle git deps by rev
Date: Tue, 01 Apr 2025 18:57:28 +0000
Message-ID: <395252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395252
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build `zed-editor_git` from [Chaotic-Nyx flake](https://github.com/chaotic-cx/nyx), fetchCargoVendor fails.
```
zed-editor> Copying to /nix/store/4mj9l52826126v9k7jwfrwmcbv6nnhjn-zed-editor-0.179.3-vendor-vendor/notify-8.0.0
zed-editor> Traceback (most recent call last):
zed-editor>   File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 318, in <module>
zed-editor>     main()
zed-editor>   File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 314, in main
zed-editor>     subcommand_func()
zed-editor>   File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 306, in <lambda>
zed-editor>     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
zed-editor>                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
This happened after an upstream PR https://github.com/zed-industries/zed/pull/27498
```patch
- notify = "6.1.1"
+ notify = { git = "https://github.com/zed-industries/notify.git", rev = "bbb9ea5ae52b253e095737847e367c30653a2e96" }
```
CC @PedroHLC, who discovered this bug

CC @TomaSajt maintainer of fetchCargoVendor
CC @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395252
