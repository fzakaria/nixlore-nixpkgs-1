From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/nixos/modules/services/ttys/kmscon.nix : add package override option
Date: Sun, 20 Apr 2025 16:37:55 +0000
Message-ID: <399859.c2817247314@nixpkgs.nixlore.dev>
In-Reply-To: <399859@nixpkgs.nixlore.dev>
References: <399859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399859#issuecomment-2817247314
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The `package` option is easy to implement, there's even a dedicated wrapper for `mkOption`: `mkPackageOption`.
2. As for `buildFlags`, there's no reliable way to implement those, as instead of the Meson-built vanilla kmscon there could be used a Make-built fork or even a rewrite in another language. Your example of `package = pkgs.kmscon.overrideAttrs {...};` is much better.
3. As for `loginPackage` or `loginCommand`: the entire NixOS is using only the original Shadow suite, I doubt that other implementations of it are portable enough to even have an option for their substitution, let alone an overlay.
