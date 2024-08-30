From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.6 -> 0.8.7
Date: Fri, 30 Aug 2024 07:16:37 +0000
Message-ID: <338258.c2320307160@nixpkgs.nixlore.dev>
In-Reply-To: <338258@nixpkgs.nixlore.dev>
References: <338258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338258#issuecomment-2320307160
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What did I do to update the package?  In particular, what did I do to update the `cargoHash`?

* `gh repo clone nixos/nixpkgs`
* edit `nixpkgs/pkgs/by-name/me/meli/package.nix`
  - change `version` from `"0.8.6"` to `"0.8.7"`
  - change `hash` (in `src = fetchzip {...}`) to `lib.fakeHash`
  - change `cargoHash` to `lib.fakeHash` (not `lib.fakeSha256` even though it's a SHA-256 hash; you'll get odd errors about nix being unable to determine the hash type if you do that)
* `env NIX_PATH=$PWD nix-env -f <nixpkgs> -i meli` (first run)
  - find the src hash in the output and replace `hash = lib.fakeHash` in `package.nix` with it
* `env NIX_PATH=$PWD nix-env -f <nixpkgs> -i meli` (second run)
  - find the cargoHash in the output and replace `cargoHash = lib.fakeHash` in `package.nix` with it
* `env NIX_PATH=$PWD nix-env -f <nixpkgs> -i meli` (third run)
  - from nix's side this would build now; these are all steps needed for a simple version bump / update
  - but there is still the rust 1.80 incompatibility...
* download `https://git.meli-email.org/meli/meli/commit/6b05279a0987315c401516cac8ff0b016a8e02a8.patch`
* create a `cargoPatches = [ ./6b05279a0987315c401516cac8ff0b016a8e02a8.patch ]` section
  - don't put the patch into a `patches` section, since that will break `cargoHash` (nix will complain about a checksum mismatch between build dir and source if you do that)
  - this does not change any hashes, so you don't have to juggle `lib.fakeHash` again
* `env NIX_PATH=$PWD nix-env -f <nixpkgs> -i meli` (fourth run)
  - this time the build succeeds (but tests fail on my machine)

Relevant docs:
* https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers-caveats
* https://nixos.org/manual/nixpkgs/stable/#rust
