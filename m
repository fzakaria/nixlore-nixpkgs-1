From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor is broken
Date: Wed, 10 Sep 2025 07:20:06 +0000
Message-ID: <347490.c3273651800@nixpkgs.nixlore.dev>
In-Reply-To: <347490@nixpkgs.nixlore.dev>
References: <347490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347490#issuecomment-3273651800
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, FHS paths are broken and won't work. You can try to add aliases to your apparmor so `/nix/store/*/` is the same as your fs root, but that will have some awkward effects because all paths will be globbed, breaking glob vs non-glob priority ranking (there is currently no system to determine one glob is "larger" than the other).
But that is a different issue and well-known, fixing this will take some more work.
