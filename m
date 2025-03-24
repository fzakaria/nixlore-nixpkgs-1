From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/modules: disallow setting internals (i.e 'config') in specialArgs of evalModules
Date: Mon, 24 Mar 2025 09:02:32 +0000
Message-ID: <392659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392659
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using internals such as `config`  or `options` in specialArgs can lead to suprising errors which are hard to debug.

This is because `specialArgs` shadows the internals. (has highest precendence)

https://github.com/NixOS/nixpkgs/pull/391101
Reverted in.
https://github.com/NixOS/nixpkgs/pull/391017

Because documentation generators use it to shadow internals:

https://github.com/NixOS/nixpkgs/blob/3597d3ddb4b66ae92d74aae6af0da7095e11c379/nixos/lib/eval-cacheable-options.nix#L35-L36

https://github.com/NixOS/nixpkgs/blob/5c81089510a71e534016fb5a7410a45e6e199058/nixos/modules/misc/documentation.nix#L61-L73

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392659
