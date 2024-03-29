From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use -oso_prefix to relativize object file paths in debug info with ld64 on macOS
Date: Fri, 29 Mar 2024 04:16:24 +0000
Message-ID: <299904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299904
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently absolute paths leak into linked binaries on macOS inside the OSO debug info section, making a lot of binaries nonreproducible since `/private/tmp/nix-build-dskfdsjlksdfl/` absolutely can arbitrarily vary between runs. This can be fixed with a ld64 feature called `-oso_prefix`, about which you can learn more here: https://milen.me/writings/apple-linker-ld64-deterministic-builds-oso-prefix/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299904
