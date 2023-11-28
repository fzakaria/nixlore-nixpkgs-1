From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 28 Nov 2023 20:42:52 +0000
Message-ID: <270537.c1830702802@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#issuecomment-1830702802
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've unified `lib.packagesFromDirectory` with the `pkgs/by-name` overlay. The `pkgs/by-name` tree is already set up in the same manner `packagesFromDirectory` expects, so I didn't need to make as many changes as anticipated (there's no extra directories without a `package.nix` for `packagesFromDirectory` to recurse into).

I've also reimplemented `packagesFromDirectory` in terms of a new helper, `lib.packageFilesFromDirectory`, which just returns a set of package paths and skips invoking `callPackage`. This also lets us hoist the directory traversal portion of the `pkgs/by-name` out of the overlay function itself, to save evaluation time if the overlay is applied multiple times.
