From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.2.1 -> 1.3.1
Date: Wed, 14 May 2025 16:10:03 +0000
Message-ID: <405425.c2880800152@nixpkgs.nixlore.dev>
In-Reply-To: <405425@nixpkgs.nixlore.dev>
References: <405425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405425#issuecomment-2880800152
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested with `nix-update -u nav` and it prints:
```
Traceback (most recent call last):
  File "/nix/store/x0c08qj7h65jday4kmm82agwx2c2xj6f-nix-update-1.11.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/x0c08qj7h65jday4kmm82agwx2c2xj6f-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/__init__.py", line 347, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/x0c08qj7h65jday4kmm82agwx2c2xj6f-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/update.py", line 545, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/x0c08qj7h65jday4kmm82agwx2c2xj6f-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/update.py", line 158, in update_src_hash
    target_hash = nix_prefetch(opts, "src")
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x0c08qj7h65jday4kmm82agwx2c2xj6f-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/update.py", line 143, in nix_prefetch
    raise UpdateError(msg)
nix_update.errors.UpdateError: failed to retrieve hash when trying to update nav.src
```
which yields a partial update with only the `x86_64-linux` hash updated
