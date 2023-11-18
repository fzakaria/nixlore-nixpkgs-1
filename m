From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.nixpkgs-check-by-name: More reliable .envrc reloading
Date: Sat, 18 Nov 2023 03:57:57 +0000
Message-ID: <268224.patch.def5df923f14@nixpkgs.nixlore.dev>
In-Reply-To: <268224@nixpkgs.nixlore.dev>
References: <268224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268224/commits/def5df923f14ab858ec2882591d6cf851be6a6bf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/nix-community/nix-direnv/issues/408 and https://github.com/nix-community/nix-direnv/pull/407
---
 pkgs/test/nixpkgs-check-by-name/.envrc | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/test/nixpkgs-check-by-name/.envrc b/pkgs/test/nixpkgs-check-by-name/.envrc
index 1d953f4bd735..4555ccf0921f 100644
--- a/pkgs/test/nixpkgs-check-by-name/.envrc
+++ b/pkgs/test/nixpkgs-check-by-name/.envrc
@@ -1 +1,7 @@
+if has nix_direnv_watch_file; then
+  nix_direnv_watch_file default.nix shell.nix
+else
+  watch_file default.nix shell.nix
+fi
+
 use nix
