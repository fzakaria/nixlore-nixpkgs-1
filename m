From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable OPENSSL_NO_VENDOR by default for rustPlatform (or in-tree rust packages?)
Date: Sun, 14 Apr 2024 07:18:35 +0000
Message-ID: <303975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303975
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`OPENSSL_NO_VENDOR` allows openssl-sys to use the openssl we provide instead of its own included one. This can reduce closure size and (perhaps?) improve security since we only have to track a small number of openssl versions.

However, there is no obvious signs indicating this should be used, unless missing it causes a build failure, or someone check `Cargo.toml` very carefully. [A search on GitHub](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+OPENSSL_NO_VENDOR&type=code&p=4) shows that currently only 63 packages have this environment variable included.

I would like to ask
1. Is this necessary or does the benefits worth using by default?
2. Can we include this environment variable in `buildRustPackage` by default?
3. Are there other ways to indicate that some packages need to add `OPENSSL_NO_VENDOR`?

One solution would be going further than vendoring every `Cargo.Lock`: create a central place to put all cargo packages (being used) and turn them into Nix derivations, so we can deal with this kind of issues easily.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303975
