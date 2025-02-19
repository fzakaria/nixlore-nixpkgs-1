From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breeze-icons: add qtsvg as a propagatedBuildInput
Date: Wed, 19 Feb 2025 10:44:34 +0000
Message-ID: <383340.patch.ffed5a949673@nixpkgs.nixlore.dev>
In-Reply-To: <383340@nixpkgs.nixlore.dev>
References: <383340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383340/commits/ffed5a94967344a2aafb97782330a541d8a2a57c
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/breeze-icons/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
index e7c75aad85fb..e01f7f6b1896 100644
--- a/pkgs/kde/frameworks/breeze-icons/default.nix
+++ b/pkgs/kde/frameworks/breeze-icons/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   python3,
   libxml2,
+  qtsvg,
 }:
 mkKdeDerivation {
   pname = "breeze-icons";
@@ -11,6 +12,11 @@ mkKdeDerivation {
     libxml2
   ];
 
+  # This package contains an SVG icon theme and an API forcing its use
+  extraPropagatedBuildInputs = [
+    qtsvg
+  ];
+
   # lots of icons, takes forever, does absolutely nothing
   dontStrip = true;
 }
