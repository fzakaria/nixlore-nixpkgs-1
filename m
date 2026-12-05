From: "neilotoole" <neilotoole@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sq: enable SQLite build tags and only build the sq binary
Date: Sat, 05 Dec 2026 05:59:19 +0000
Message-ID: <597814.patch.98995fe9a983@nixpkgs.nixlore.dev>
In-Reply-To: <597814@nixpkgs.nixlore.dev>
References: <597814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597814/commits/98995fe9a98353b8a959909ad227356e9ee8a9a5
X-GitHub-Login: neilotoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sq needs various sqlite build tags for some SQLite functionality
(sq embeds SQLite). This commit brings the nix package in line
with the sq upstream.

It also excludes internal sq dev tools.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sq/sq/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sq/sq/package.nix b/pkgs/by-name/sq/sq/package.nix
index 4924bbd66ba2..05e2881cc3a0 100644
--- a/pkgs/by-name/sq/sq/package.nix
+++ b/pkgs/by-name/sq/sq/package.nix
@@ -25,11 +25,22 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
+  subPackages = [ "." ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   # Some tests violates sandbox constraints.
   doCheck = false;
 
+  tags = [
+    "sqlite_vtable"
+    "sqlite_stat4"
+    "sqlite_fts5"
+    "sqlite_introspect"
+    "sqlite_json"
+    "sqlite_math_functions"
+  ];
+
   ldflags = [
     "-s"
     "-X=github.com/neilotoole/sq/cli/buildinfo.Version=v${finalAttrs.version}"
