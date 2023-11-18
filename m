From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flask-themes2: patch tests
Date: Sat, 18 Nov 2023 15:36:54 +0000
Message-ID: <268322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268322
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests were broken for Flask version 2.3+ which caused the build to fail, this patch fixes that. PR to upstream the patch: https://github.com/sysr-q/flask-themes2/pull/15

## Description of changes

I'm reloading the flask_themes2 module before every test which ensures that it recreates its global objects.
Needed because Flask version 2.3+ treats setup after any requests have been made as an error and every test does some setup.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268322
base-commit: 9661e33f2926277abd5e8290bb4d47be65400dc3
