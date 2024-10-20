From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libsForQt5.libqofono: fix substituteAll usage
Date: Sun, 20 Oct 2024 15:34:00 +0000
Message-ID: <350039.patch.1f0044428f5a@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039/commits/1f0044428f5ae1c58504e07aed930095c18410dc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...01-NixOS-provide-mobile-broadband-provider-info-path.patch | 4 ++--
 pkgs/development/libraries/libqofono/default.nix              | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libqofono/0001-NixOS-provide-mobile-broadband-provider-info-path.patch b/pkgs/development/libraries/libqofono/0001-NixOS-provide-mobile-broadband-provider-info-path.patch
index 94b4c61befe5..825c9e0c3825 100644
--- a/pkgs/development/libraries/libqofono/0001-NixOS-provide-mobile-broadband-provider-info-path.patch
+++ b/pkgs/development/libraries/libqofono/0001-NixOS-provide-mobile-broadband-provider-info-path.patch
@@ -16,7 +16,7 @@ index b5877ed..455167c 100644
      QString provider = providerString;
  
 -    query.setFocus(QUrl("/usr/share/mobile-broadband-provider-info/serviceproviders.xml"));
-+    query.setFocus(QUrl("@mobile-broadband-provider-info@/share/mobile-broadband-provider-info/serviceproviders.xml"));
++    query.setFocus(QUrl("@mobileBroadbandProviderInfo@/share/mobile-broadband-provider-info/serviceproviders.xml"));
  
      if (provider.contains("\'")) {
          provider = provider.replace("\'", "&apos;");
@@ -25,7 +25,7 @@ index b5877ed..455167c 100644
  #ifdef QOFONO_PROVISIONING
      QXmlQuery query;
 -    query.setFocus(QUrl("/usr/share/mobile-broadband-provider-info/serviceproviders.xml"));
-+    query.setFocus(QUrl("@mobile-broadband-provider-info@/share/mobile-broadband-provider-info/serviceproviders.xml"));
++    query.setFocus(QUrl("@mobileBroadbandProviderInfo@/share/mobile-broadband-provider-info/serviceproviders.xml"));
  
      QString providerStr = provider;
      if (providerStr.contains("\'")) {
diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index a7d7868f30b3..f337de228a3e 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -23,7 +23,7 @@ mkDerivation rec {
   patches = [
     (substituteAll {
       src = ./0001-NixOS-provide-mobile-broadband-provider-info-path.patch;
-      inherit mobile-broadband-provider-info;
+      mobileBroadbandProviderInfo = mobile-broadband-provider-info;
     })
     ./0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch
   ];
