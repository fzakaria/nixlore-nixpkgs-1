From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaca: 3.2.3 -> 3.3.2
Date: Tue, 08 Apr 2025 19:59:08 +0000
Message-ID: <397171.r2751245321@nixpkgs.nixlore.dev>
In-Reply-To: <397171@nixpkgs.nixlore.dev>
References: <397171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397171#pullrequestreview-2751245321
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get the following error while building this package:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hj3vilhqngc0pjy9yllli63asdh0z1q1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Traceback (most recent call last):
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 318, in <module>
    main()
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 314, in main
    subcommand_func()
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 305, in <lambda>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 126, in create_vendor_staging
    cargo_lock_toml = load_toml(lockfile_path)
                      ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h536wymibaydldashx6s1ccpw9cbyb75-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 22, in load_toml
    with open(path, "rb") as f:
         ^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
```
