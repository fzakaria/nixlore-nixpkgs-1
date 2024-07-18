From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmagent: dont update via nixpkgs-update
Date: Thu, 18 Jul 2024 05:54:25 +0000
Message-ID: <328097.patch.4811b4cbb1f0@nixpkgs.nixlore.dev>
In-Reply-To: <328097@nixpkgs.nixlore.dev>
References: <328097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328097/commits/4811b4cbb1f0ad1923196b9ebb0b8f86808e143b
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmagent/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vm/vmagent/package.nix b/pkgs/by-name/vm/vmagent/package.nix
index de62ddd2d386..f31526026319 100644
--- a/pkgs/by-name/vm/vmagent/package.nix
+++ b/pkgs/by-name/vm/vmagent/package.nix
@@ -1,4 +1,8 @@
 { lib, victoriametrics }:
+
+# This package is build out of the victoriametrics package.
+# so no separat update prs are needed for vmagent
+# nixpkgs-update: no auto update
 lib.addMetaAttrs { mainProgram = "vmagent"; } (
   victoriametrics.override {
     withServer = false;
