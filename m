From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Mon, 18 Nov 2024 14:31:25 +0000
Message-ID: <355785.rc1846689439@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1846622400@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1846622400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1846689439
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/Cargo.lock b/pkgs/by-name/po/porn-vault/Cargo.lock

I get
```
Running phase: buildPhase
Traceback (most recent call last):
  File "/nix/store/rhm7zn3pxrm6805v5fkbvyrxa53yf8fb-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 283, in <module>
    main()
  File "/nix/store/rhm7zn3pxrm6805v5fkbvyrxa53yf8fb-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 279, in main
    subcommand_func()
  File "/nix/store/rhm7zn3pxrm6805v5fkbvyrxa53yf8fb-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 270, in <lambda>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rhm7zn3pxrm6805v5fkbvyrxa53yf8fb-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 95, in create_vendor_staging
    cargo_toml = load_toml(lockfile_path)
                 ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rhm7zn3pxrm6805v5fkbvyrxa53yf8fb-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 20, in load_toml
    with open(path, "rb") as f:
         ^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
```
which makes sense, since if we don't have a lock there's no guarantee the hash won't change if a new minor release of some lib releases
