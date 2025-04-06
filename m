From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lix: fix various static/cross breakage
Date: Sun, 06 Apr 2025 17:37:56 +0000
Message-ID: <396085.c2781526804@nixpkgs.nixlore.dev>
In-Reply-To: <396085@nixpkgs.nixlore.dev>
References: <396085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396085#issuecomment-2781526804
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a more precise reproducer? On commit 42a1c966be226125b48c384171c44c651c236c22 (current nixos-unstable) with an x86_64-linux host, `nix build -f . pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-eval-jobs` succeeds and `nix-store --query --references result` looks fine. On the other hand `NIXPKGS_ALLOW_BROKEN=1 nix build -f . pkgsStatic.lixPackageSets.latest.nix-eval-jobs` due to libarchive-related linkage errors (probably due to the propagation of static libraries being broken again, but I'm not familiar with how that mechanism is supposed to work at all).
