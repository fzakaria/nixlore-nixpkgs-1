From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Thu, 01 Feb 2024 15:45:53 +0000
Message-ID: <283405.c1921627905@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-1921627905
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit that (1) pulls out the tests from `sgx-ssl` into a separate derivation, (2) we only _build_ but not _run_ the tests, since only real Intel HW can run (both SIM and HW!), and (3) added a Intel SGX `HW` test variant like the others.

You can run the tests (only on real Intel hardware) with:
```bash
$ nix run .#sgx-ssl.tests.HW
$ nix run .#sgx-ssl.tests.SIM
```
OfBorg is now finally green on x86_64-linux : ) <https://github.com/NixOS/nixpkgs/pull/283405/checks?check_run_id=21114692010>

Not sure why OfBorg build is hanging on arm64-darwin or x86_64-darwin... All the packages should be marked x86_64-linux only. EDIT: nvm, guess it just takes a long time to do nothing.
