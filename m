From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_cudart.out: unintended symlink at lib/libcuda.so
Date: Mon, 04 Mar 2024 20:00:19 +0000
Message-ID: <293320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293320
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Due to https://github.com/NixOS/nixpkgs/issues/271792 we're generating an unintended symlink at `$out/lib/libcuda.so` which points at the fake driver, contaminates the runpaths, and ultimately breaks the experimental `LD_FALLBACK_PATH`.

### Steps to reproduce


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293320
