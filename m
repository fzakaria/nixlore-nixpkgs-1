From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Fri, 28 Jun 2024 23:07:55 +0000
Message-ID: <323256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream release is a big change from a pure Lua based CLI to Rust. The Rust CLI still includes a Lua VM that loads the rest of the system and the whole build is still autotools based, so *most* of the current derivation should apply including LuaRock dependencies. The only significant change is the addition of some Rust tooling.

See upstream release notes for [v0.15.0](https://github.com/sile-typesetter/sile/releases/tag/v0.15.0), [v0.15.1](https://github.com/sile-typesetter/sile/releases/tag/v0.15.1), [v0.15.2](https://github.com/sile-typesetter/sile/releases/tag/v0.15.2), [v0.15.3](https://github.com/sile-typesetter/sile/releases/tag/v0.15.3), [v0.15.4](https://github.com/sile-typesetter/sile/releases/tag/v0.15.4), and [v0.15.5](https://github.com/sile-typesetter/sile/releases/tag/v0.15.5).

Most of this is copied from the project's Flake which has adapted to the changes during the development process. The one thing *not* reflected here yet is the ability to change the Lua version by selecting a different package. I wasn't quite sure how to adapt that out of the flake into this derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323256
base-commit: 85d1ce17545959888825b61cae1a1a7e0841fce8
