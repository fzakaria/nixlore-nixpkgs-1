From: "madsbv" <madsbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-semver-checks: Permission denied to `.cargo-lock` during rebuild on aarch64-darwin
Date: Sat, 22 Nov 2025 22:32:01 +0000
Message-ID: <413204.c3567099549@nixpkgs.nixlore.dev>
In-Reply-To: <413204@nixpkgs.nixlore.dev>
References: <413204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413204#issuecomment-3567099549
X-GitHub-Login: madsbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue, except on unstable trying to build cargo-semver-checks 0.45.0 with Rust version 1.90.

Building from stable 25.05 works fine for me, as does building cargo-semver-checks 0.44.0 from any commit prior to https://github.com/NixOS/nixpkgs/commit/af892a833bbd5b61700f4409bd96afbd708eb9d6. This commit updates cargo-semver-checks from 0.44.0 to 0.45.0; building 0.45.0 from this commit gives me the same permission denied error on `/tmp/test_crates/debug/.cargo-lock` as above, and then subsequently a bunch of failing tests with error messages like:
```
       > thread '<unnamed>' panicked at src/query.rs:548:161:
       > failed to load metadata: Could not load ./localdata/test_data/struct_repr_transparent_removed/old/metadata.json file. These files are newly required as of PR#1007. Please re-run ./scripts/regenerate_test_rustdocs.sh
       >
       > Caused by:
       >     No such file or directory (os error 2)
```
