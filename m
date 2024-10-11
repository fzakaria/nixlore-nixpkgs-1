From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nemu
Date: Fri, 11 Oct 2024 18:28:44 +0000
Message-ID: <347934.c2407930424@nixpkgs.nixlore.dev>
In-Reply-To: <347934@nixpkgs.nixlore.dev>
References: <347934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347934#issuecomment-2407930424
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.nemu.x86_64-linux/all
https://hydra.nixos.org/build/274342335

Second error from logs (on which build fails) seems to come from here:
https://github.com/NixOS/nixpkgs/blob/e186dd1a34be7a76c6e2c038ab4b759faec32d5d/pkgs/build-support/setup-hooks/strip.sh#L84
which suggests that hook does not work with `find` from `busybox` after https://github.com/NixOS/nixpkgs/commit/eb80f3212ba094248927977690596db6dea2112a because `busybox` does not have `-printf`

---

The easiest fix would be to remove `busybox` from `buildInputs` of `nemu` as seemingly the only thing in `nemu` source that is using `start-stop-daemon` (`sh/ntty`) is already patched to `busybox` path:
https://github.com/NixOS/nixpkgs/blob/5633bcff0c6162b9e4b5f1264264611e950c8ec7/pkgs/by-name/ne/nemu/package.nix#L88-L88

Thought somebody who uses `nemu` should test if it works properly after.
