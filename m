From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] remove all `src = ./.` entries that unintentionally include their own `.nix` files
Date: Wed, 03 Apr 2024 18:42:09 +0000
Message-ID: <301014.c2035334977@nixpkgs.nixlore.dev>
In-Reply-To: <301014@nixpkgs.nixlore.dev>
References: <301014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301014#issuecomment-2035334977
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick check for false positives, found four:

#### Uses `lib.cleanSourceWith` to filter out default.nix

[pkgs/build-support/node/fetch-npm-deps/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/fetch-npm-deps/default.nix#L9) 
[maintainers/scripts/convert-to-import-cargo-lock/default.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/convert-to-import-cargo-lock/default.nix#L7)
[pkgs/misc/documentation-highlighter/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/documentation-highlighter/default.nix#L11)

#### Found `src = ./.` in a comment

[pkgs/build-support/release/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/release/default.nix#L99)
