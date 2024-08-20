From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv: add maintainers
Date: Tue, 20 Aug 2024 17:07:12 +0000
Message-ID: <336113.patch.9ce6da76e70c@nixpkgs.nixlore.dev>
In-Reply-To: <336113@nixpkgs.nixlore.dev>
References: <336113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336113/commits/9ce6da76e70c5a08a1f5ef4ec18de29cda2df2c0
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 7 +++++++
 pkgs/development/mobile/androidenv/default.nix | 6 ++++++
 2 files changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cdf210160d3c..cbe5b69f32d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7950,6 +7950,13 @@
     github = "hacker1024";
     githubId = 20849728;
   };
+  hadilq = {
+    name = "Hadi Lashkari Ghouchani";
+    email = "hadilq.dev@gmail.com";
+    github = "hadilq";
+    githubId = 5190539;
+    keys = [ { fingerprint = "AD3D 53CB A68A FEC0 8065  BCBB 416A D9E8 E372 C075"; } ];
+  };
   hagl = {
     email = "harald@glie.be";
     github = "hagl";
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 4b23d9f4f287..fbababf9af2c 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -23,4 +23,10 @@ rec {
   };
 
   test-suite = pkgs.callPackage ./test-suite.nix {};
+
+  meta = with pkgs.lib; {
+    description = "Android SDK & sdkmanager";
+    homepage = "https://developer.android.com/tools/sdkmanager";
+    maintainers = with maintainers; [ numinit hadilq ];
+  };
 }
