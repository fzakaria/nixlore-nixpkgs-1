From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions.nix_2_24: fix build against lowdown 2.0.2
Date: Tue, 03 Jun 2025 21:26:29 +0000
Message-ID: <413730.patch.db90b2797638@nixpkgs.nixlore.dev>
In-Reply-To: <413730@nixpkgs.nixlore.dev>
References: <413730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413730/commits/db90b27976387040e64eec33146f661f5416fb10
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common-autoconf.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common-autoconf.nix b/pkgs/tools/package-management/nix/common-autoconf.nix
index 6f9b4fef5747..894380f71cf0 100644
--- a/pkgs/tools/package-management/nix/common-autoconf.nix
+++ b/pkgs/tools/package-management/nix/common-autoconf.nix
@@ -254,6 +254,14 @@ let
       "--enable-lto"
     ];
 
+    env.CXXFLAGS = toString (
+      lib.optionals (lib.versionAtLeast lowdown.version "1.4.0") [
+        # Autotools based build system wasn't updated with the backport of
+        # https://github.com/NixOS/nix/pull/12115, so set the define explicitly.
+        "-DHAVE_LOWDOWN_1_4"
+      ]
+    );
+
     makeFlags = [
       # gcc runs multi-threaded LTO using make and does not yet detect the new fifo:/path style
       # of make jobserver. until gcc adds support for this we have to instruct make to use this
