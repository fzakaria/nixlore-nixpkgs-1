From: "s-celles" <s-celles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sat, 12 Sep 2026 19:59:05 +0000
Message-ID: <399988.c5648326955@nixpkgs.nixlore.dev>
In-Reply-To: <399988@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#issuecomment-5648326955
X-GitHub-Login: s-celles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I independently packaged juliaup as a standalone Nix flake ([s-celles/juliaup-nix](https://github.com/s-celles/juliaup-nix)) and confirmed that `rustPlatform.buildRustPackage` works well on x86_64-linux with the current release (v1.22.3). Sharing findings in case they help move this PR forward.

**Hashes for v1.22.3**

```nix
src = fetchFromGitHub {
  owner = "JuliaLang";
  repo = "juliaup";
  rev = "v1.22.3";
  hash = "sha256-oWg5mGQpWDR9nU8b0S1XDa0CyssPfHCjZJeacvdO4RM=";
};
cargoHash = "sha256-AP+HG3GPHiT0prjXQT+OI4xOa4sOFi3uT3GN3lsqzz8=";
```

**`doCheck = false`**

The installer/uninstaller tests write to `$HOME` and fail in the Nix sandbox. Setting `doCheck = false` is the pragmatic fix; unit tests can be re-enabled separately once the sandbox issue is understood.

**The `julia` binary / `current_exe()` problem**

juliaup uses `current_exe()` to decide whether to launch Julia or show its own CLI. On Linux, `current_exe()` reads `/proc/self/exe`, which resolves symlinks all the way to the store path — so a `julia → juliaup` symlink always makes juliaup see itself as `juliaup`, not `julia`, and it shows its CLI help instead of launching Julia.

The upstream workaround (hardlinks) doesn't work across devices (store → home). What does work: a small shell wrapper that reads `~/.julia/juliaup/juliaup.json` and `exec`s the right Julia binary directly. In my flake this is a separate `packages.julia` built with `writeShellScriptBin`, using `jq` to parse the JSON.

For nixpkgs the same approach could be a `makeWrapper`-based script or a dedicated derivation. The key point is that shipping a `julia` symlink pointing to the juliaup store binary **will not work**.

Feel free to reuse my work if that helps.
