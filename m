From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/man-db:_fix_cross=E2=80=90compilation?=
Date: Mon, 09 Jun 2025 15:37:43 +0000
Message-ID: <415044.c2956161270@nixpkgs.nixlore.dev>
In-Reply-To: <415044@nixpkgs.nixlore.dev>
References: <415044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415044#issuecomment-2956161270
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure what you mean; isn’t that just the same as `pkgs.buildPackages.man-db`? The problem is that we can’t carry across customizations from `documentation.man.man-db.package` (e.g. consider `pkgs.man-db.override { some-dependency = pkgs.runCommand "…${pkgs.foo}…"; }` to see why it’s hopeless to try and “re‐splice” the entire thing).
