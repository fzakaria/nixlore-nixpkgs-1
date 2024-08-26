From: "Achmad Fathoni" <fathoni.id@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-nm: patch IPsec strongswan binary path
Date: Mon, 26 Aug 2024 11:25:45 +0000
Message-ID: <337447.patch.6a1f95b56c6f@nixpkgs.nixlore.dev>
In-Reply-To: <337447@nixpkgs.nixlore.dev>
References: <337447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337447/commits/6a1f95b56c6f73e359d4c86e0a395459c89fafaa
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-nm/0002-openvpn-binary-path.patch  | 13 ----------
 pkgs/kde/plasma/plasma-nm/default.nix         | 18 ++++++++++---
 pkgs/kde/plasma/plasma-nm/vpn-bin-path.patch  | 26 +++++++++++++++++++
 3 files changed, 41 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/kde/plasma/plasma-nm/0002-openvpn-binary-path.patch
 create mode 100644 pkgs/kde/plasma/plasma-nm/vpn-bin-path.patch

diff --git a/pkgs/kde/plasma/plasma-nm/0002-openvpn-binary-path.patch b/pkgs/kde/plasma/plasma-nm/0002-openvpn-binary-path.patch
deleted file mode 100644
index c32e73bc2c6c..000000000000
--- a/pkgs/kde/plasma/plasma-nm/0002-openvpn-binary-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/vpn/openvpn/openvpnadvancedwidget.cpp b/vpn/openvpn/openvpnadvancedwidget.cpp
-index 2f11ba1d..310f11b4 100644
---- a/vpn/openvpn/openvpnadvancedwidget.cpp
-+++ b/vpn/openvpn/openvpnadvancedwidget.cpp
-@@ -75,7 +75,7 @@ OpenVpnAdvancedWidget::OpenVpnAdvancedWidget(const NetworkManager::VpnSetting::P
-     connect(m_ui->cmbProxyType, static_cast<void (QComboBox::*)(int)>(&QComboBox::currentIndexChanged), this, &OpenVpnAdvancedWidget::proxyTypeChanged);
- 
-     // start openVPN process and get its cipher list
--    const QString openVpnBinary = QStandardPaths::findExecutable("openvpn", QStringList{"/sbin", "/usr/sbin"});
-+    const QString openVpnBinary = "@openvpn@/bin/openvpn";
-     const QStringList ciphersArgs(QLatin1String("--show-ciphers"));
-     const QStringList versionArgs(QLatin1String("--version"));
- 
diff --git a/pkgs/kde/plasma/plasma-nm/default.nix b/pkgs/kde/plasma/plasma-nm/default.nix
index 3662452bad7b..5747260884a2 100644
--- a/pkgs/kde/plasma/plasma-nm/default.nix
+++ b/pkgs/kde/plasma/plasma-nm/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   replaceVars,
   pkg-config,
@@ -6,14 +7,19 @@
   mobile-broadband-provider-info,
   openconnect,
   openvpn,
+  strongswan,
 }:
+let
+  vpns = {
+    openvpn = lib.getExe openvpn;
+    strongswan = lib.getExe' strongswan "ipsec";
+  };
+in
 mkKdeDerivation {
   pname = "plasma-nm";
 
   patches = [
-    (replaceVars ./0002-openvpn-binary-path.patch {
-      inherit openvpn;
-    })
+    (replaceVars ./vpn-bin-path.patch vpns)
   ];
 
   extraNativeBuildInputs = [ pkg-config ];
@@ -22,4 +28,10 @@ mkKdeDerivation {
     mobile-broadband-provider-info
     openconnect
   ];
+
+  # Manually register UTF-16 QString paths so Nix knows about hidden runtime dependencies
+  postFixup = ''
+    mkdir -p $out/nix-support
+    echo "${lib.concatStringsSep ":" (lib.attrValues vpns)}" > $out/nix-support/depends
+  '';
 }
diff --git a/pkgs/kde/plasma/plasma-nm/vpn-bin-path.patch b/pkgs/kde/plasma/plasma-nm/vpn-bin-path.patch
new file mode 100644
index 000000000000..2ae743628711
--- /dev/null
+++ b/pkgs/kde/plasma/plasma-nm/vpn-bin-path.patch
@@ -0,0 +1,26 @@
+diff --git a/vpn/l2tp/l2tpipsecwidget.cpp b/vpn/l2tp/l2tpipsecwidget.cpp
+index 487c329cd..084bec658 100644
+--- a/vpn/l2tp/l2tpipsecwidget.cpp
++++ b/vpn/l2tp/l2tpipsecwidget.cpp
+@@ -338,7 +338,7 @@ bool L2tpIpsecWidget::hasIpsecDaemon()
+         return true;
+     }
+ 
+-    QString ipsecBinary = QStandardPaths::findExecutable(QStringLiteral("ipsec"), QStringList() << QStringLiteral("/sbin") << QStringLiteral("/usr/sbin"));
++    QString ipsecBinary = QStringLiteral("@strongswan@");
+ 
+     // On some Linux distributions, ipsec executable has been renamed strongswan
+     if (ipsecBinary.isEmpty()) {
+diff --git a/vpn/openvpn/openvpnadvancedwidget.cpp b/vpn/openvpn/openvpnadvancedwidget.cpp
+index cbe74d622..174eee8ba 100644
+--- a/vpn/openvpn/openvpnadvancedwidget.cpp
++++ b/vpn/openvpn/openvpnadvancedwidget.cpp
+@@ -80,7 +80,7 @@ OpenVpnAdvancedWidget::OpenVpnAdvancedWidget(const NetworkManager::VpnSetting::P
+     });
+ 
+     // start openVPN process and get its cipher list
+-    const QString openVpnBinary = QStandardPaths::findExecutable("openvpn", QStringList{"/sbin", "/usr/sbin"});
++    const QString openVpnBinary = QStringLiteral("@openvpn@");
+     const QStringList ciphersArgs(QLatin1String("--show-ciphers"));
+     const QStringList versionArgs(QLatin1String("--version"));
+ 
