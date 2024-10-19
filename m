From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from zlib/minizip to zlib-ng/minizip-ng?
Date: Sat, 19 Oct 2024 21:27:50 +0000
Message-ID: <263750.c2424218752@nixpkgs.nixlore.dev>
In-Reply-To: <263750@nixpkgs.nixlore.dev>
References: <263750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263750#issuecomment-2424218752
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make an attempt at doing this from both an overlay and inside of a nixpkgs fork, and failed. The issue I encountered is that zlib-ng requires cmake, which requires libarchive/bzip2, which requires perl, which then requires zlib-ng. This resulted in an infinite recursion error 😕 Any ideas on how to solve this?

I simply changed pkgs/top-level/all-packages.nix to use `zlib = zlib-ng.override { withZlibCompat = true; };` right below `zlib-ng = callPackage`
