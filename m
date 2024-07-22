From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graylog-6_0: init at 6.0.4
Date: Mon, 22 Jul 2024 23:33:23 +0000
Message-ID: <329274.patch.82314e909637@nixpkgs.nixlore.dev>
In-Reply-To: <329274@nixpkgs.nixlore.dev>
References: <329274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329274/commits/82314e909637b3634fc166a3cc8384ed74973e5e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 412f485211e10aa4587b24c98235075ab824000e)
---
 pkgs/tools/misc/graylog/6.0.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/tools/misc/graylog/6.0.nix

diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
new file mode 100644
index 000000000000..ea8d2cddeb4f
--- /dev/null
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -0,0 +1,9 @@
+{ callPackage, lib, ...}:
+let
+  buildGraylog = callPackage ./graylog.nix {};
+in buildGraylog {
+  version = "6.0.4";
+  sha256 = "sha256-PU7AepIRwx7FibBkZaQUWUy3v2MeM7cS77FH28aj8I8=";
+  maintainers = with lib.maintainers; [ bbenno ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1cb68de6596..81e95e8fc51c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8587,6 +8587,8 @@ with pkgs;
 
   graylog-5_2 = callPackage ../tools/misc/graylog/5.2.nix { };
 
+  graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
+
   graylogPlugins = recurseIntoAttrs (
     callPackage ../tools/misc/graylog/plugins.nix { }
   );
