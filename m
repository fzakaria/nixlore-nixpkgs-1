From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-caffeine: init at 2025-09-29
Date: Sun, 28 Sep 2025 17:02:55 +0000
Message-ID: <418845.c3343885888@nixpkgs.nixlore.dev>
In-Reply-To: <418845@nixpkgs.nixlore.dev>
References: <418845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418845#issuecomment-3343885888
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer builds for me (built with the beta1.1 commits):
```
cosmic-ext-applet-caffeine> Traceback (most recent call last):
cosmic-ext-applet-caffeine>   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
cosmic-ext-applet-caffeine>     main()
cosmic-ext-applet-caffeine>     ~~~~^^
cosmic-ext-applet-caffeine>   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
cosmic-ext-applet-caffeine>     subcommand_func()
cosmic-ext-applet-caffeine>     ~~~~~~~~~~~~~~~^^
cosmic-ext-applet-caffeine>   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
cosmic-ext-applet-caffeine>     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
cosmic-ext-applet-caffeine>                              ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
cosmic-ext-applet-caffeine>   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
cosmic-ext-applet-caffeine>     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
cosmic-ext-applet-caffeine>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
cosmic-ext-applet-caffeine>   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 233, in copy_and_patch_git_crate_subtree
cosmic-ext-applet-caffeine>     shutil.copytree(crate_tree, crate_out_dir, ignore=ignore_func)
cosmic-ext-applet-caffeine>     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
cosmic-ext-applet-caffeine>   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/shutil.py", line 593, in copytree
cosmic-ext-applet-caffeine>     return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
cosmic-ext-applet-caffeine>                      ignore=ignore, copy_function=copy_function,
cosmic-ext-applet-caffeine>                      ignore_dangling_symlinks=ignore_dangling_symlinks,
cosmic-ext-applet-caffeine>                      dirs_exist_ok=dirs_exist_ok)
cosmic-ext-applet-caffeine>   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/shutil.py", line 491, in _copytree
cosmic-ext-applet-caffeine>     os.makedirs(dst, exist_ok=dirs_exist_ok)
cosmic-ext-applet-caffeine>     ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
cosmic-ext-applet-caffeine>   File "<frozen os>", line 228, in makedirs
cosmic-ext-applet-caffeine> FileExistsError: [Errno 17] File exists: '/nix/store/y4ha6sjyrk9z16bzqxfl23cldfjw3i0k-cosmic-ext-applet-caffeine-0-unstable-2025-06-26-vendor/smithay-client-toolkit-0.19.2'
```
Kind of an odd looking error...
