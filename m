From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: add overrideRust attribute
Date: Tue, 13 Feb 2024 01:24:40 +0000
Message-ID: <288430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288430
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets you write code like this:
```nix
let
  pkgs = import <nixpkgs> {};
  version = "0.1.15";
in
pkgs.ruff.overrideRust {
  inherit version;

  src = pkgs.fetchFromGitHub {
    owner = "astral-sh";
    repo = "ruff";
    rev = "v${version}";
    hash = "sha256-DzdzMO9PEwf4HmpG8SxRJTmdrmkXuQ8RsIchvsKstH8=";
  };

  cargoHash = "sha256-MpiWdNUs66OGYfOJo1kJQTCqjrk/DAYecaLf6GUUKew=";

  patches = [];
}
```
Previously, it was essentially impossible to override `cargoHash`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288430
base-commit: 8769e84829f202177373676db04ccd8f645c9ece
