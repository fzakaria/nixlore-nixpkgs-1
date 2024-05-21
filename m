From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages.bluedevil: work around broken upstream tarball
Date: Tue, 21 May 2024 18:11:06 +0000
Message-ID: <313448.patch.bff37b6408d2@nixpkgs.nixlore.dev>
In-Reply-To: <313448@nixpkgs.nixlore.dev>
References: <313448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313448/commits/bff37b6408d2488e603d5d62a87f3a5a381f0e0c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/bluedevil/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/bluedevil/default.nix b/pkgs/kde/plasma/bluedevil/default.nix
index 993d121d1f37..8d6f01a2e13b 100644
--- a/pkgs/kde/plasma/bluedevil/default.nix
+++ b/pkgs/kde/plasma/bluedevil/default.nix
@@ -1,9 +1,21 @@
 {
   mkKdeDerivation,
+  fetchFromGitLab,
+  sources,
   shared-mime-info,
 }:
-mkKdeDerivation {
+mkKdeDerivation rec {
   pname = "bluedevil";
 
+  # Upstream tarball is broken, so fetch from Invent temporarily.
+  # FIXME: remove in next release.
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma";
+    repo = "bluedevil";
+    rev = "v${sources.${pname}.version}";
+    hash = "sha256-3scHXPZ6dSWa2yea89R1u4jbkr6IFP6jvTLEC4O5uYY=";
+  };
+
   extraNativeBuildInputs = [shared-mime-info];
 }
