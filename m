From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Avoid top-level `with ...;` in lib/kernel.nix
Date: Mon, 11 Mar 2024 15:10:02 +0000
Message-ID: <295007.patch.1f120c454a0d@nixpkgs.nixlore.dev>
In-Reply-To: <295007@nixpkgs.nixlore.dev>
References: <295007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295007/commits/1f120c454a0d95577f303575cf11de7b62ef4bd8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/kernel.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/kernel.nix b/lib/kernel.nix
index 33da9663a8ed..7391f9e5d079 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -1,6 +1,8 @@
 { lib }:
 
-with lib;
+let
+  inherit (lib) mkIf versionAtLeast versionOlder;
+in
 {
 
 
