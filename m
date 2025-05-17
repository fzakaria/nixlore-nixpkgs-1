From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.fetchDeps: allow overriding the hash using `.override`
Date: Sat, 17 May 2025 01:48:39 +0000
Message-ID: <407784.patch.a8b3c34d4e8a@nixpkgs.nixlore.dev>
In-Reply-To: <407784@nixpkgs.nixlore.dev>
References: <407784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407784/commits/a8b3c34d4e8a245ed4feb1247aa5616b22f89f4a
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/fetch-deps/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 7e2b82d9b414..024aec34119d 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -11,7 +11,7 @@
 }:
 
 {
-  fetchDeps =
+  fetchDeps = lib.makeOverridable (
     {
       hash ? "",
       pname,
@@ -120,7 +120,8 @@
         }
         // hash'
       )
-    );
+    )
+  );
 
   configHook = makeSetupHook {
     name = "pnpm-config-hook";
