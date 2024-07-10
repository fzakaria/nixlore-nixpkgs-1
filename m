From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: multiple outputs for kernel targets
Date: Wed, 10 Jul 2024 13:38:59 +0000
Message-ID: <324419.c2220536928@nixpkgs.nixlore.dev>
In-Reply-To: <324419@nixpkgs.nixlore.dev>
References: <324419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324419#issuecomment-2220536928
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall really like the concept! Would be very nice to be able to easily switch between different kernel image types without incurring the cost of a rebuild. I think using derivation outputs as the differentiator between different image types seems like the right way to go here. I think we will also need to modify https://github.com/nixos/nixpkgs/blob/d5e0de612a503ff9c1a3fe2d0853c0fbbe336fbd/nixos/modules/system/activation/top-level.nix#L104 to take account for this as well. This also probably makes that option (`system.boot.loader.kernelFile`) the best way to go for choosing the kernel image type for a given nixos config, so it probably makes sense to make that option no longer marked as internal.
