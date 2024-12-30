From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opendkim: Create 2048 bit keys be default
Date: Mon, 30 Dec 2024 21:47:18 +0000
Message-ID: <369502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369502
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opendkim package will create a default key if one is not found:
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/mail/opendkim.nix#L136

We should pass in the `-b 2028` argument to generate more secure keys by default.

See https://sendgrid.com/en-us/blog/2048-bit-dkim-keys for the recommendation.

We could also make the key length configurable if we thought it was necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369502
