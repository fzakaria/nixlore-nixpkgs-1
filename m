From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC internal compiler error: Segmentation fault
Date: Fri, 01 Dec 2023 08:39:56 +0000
Message-ID: <271386.c1835691513@nixpkgs.nixlore.dev>
In-Reply-To: <271386@nixpkgs.nixlore.dev>
References: <271386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271386#issuecomment-1835691513
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I've just moved the issue to the Nixpkgs repository as it's (probably) not something that concerns Nix itself, but rather Nix-packaged packages.

My first intuition as to why this used to work and now breaks is that you import `<nixpkgs>` which points to the ambient Nixpkgs version you have on your system, and that one changed for some reason.
Maybe trying to pin Nixpkgs to a known-working revision (using https://nix.dev/tutorials/first-steps/towards-reproducibility-pinning-nixpkgs.html) would fix it.
