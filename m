From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbctl: 0.16 -> 0.17, adoption
Date: Sun, 11 May 2025 00:24:50 +0000
Message-ID: <406002.r2831173140@nixpkgs.nixlore.dev>
In-Reply-To: <406002@nixpkgs.nixlore.dev>
References: <406002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406002#pullrequestreview-2831173140
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are you really sure you built this? Every version bump accompanies a hash change.
changed version -> changed sources -> changed hash. If you did build this then probably nix substituted from cache due to the hash not changing...

Anyway, please replace both hashes with `lib.fakeHash` and try building again. The nix build process will tell you exactly what you need to replace it with.

Also on a separate note please remove the nested `with` statement according to https://nix.dev/guides/best-practices#with-attrset-expression.

Also change your pr title to `sbctl: 0.16 -> 0.17, adoption`.

Edit: this will not work properly. You also need to add yourself to the maintainers file at https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit

Please (for real) read CONTRIBUTING.md. I know it's very long but it will make this easier
