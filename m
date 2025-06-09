From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/man-db:_fix_cross=E2=80=90compilation?=
Date: Mon, 09 Jun 2025 16:12:16 +0000
Message-ID: <415044.c2956253784@nixpkgs.nixlore.dev>
In-Reply-To: <415044@nixpkgs.nixlore.dev>
References: <415044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415044#issuecomment-2956253784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, that would work for simple cases. In practice I expect the substantive things we’d want to handle would be overrides, though, which that would still struggle with.

I believe the ideal long‐term solution would be to encourage constructions like `documentation.man.man-db.package = pkgs: pkgs.man-db.override { … };`. (Or maybe just to allow `callPackage` forms so you could write `documentation.man.man-db.package = { man-db }: man-db.override { … };`?)
