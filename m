From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/stirling-pdf: daemon users do not have a dbus session
Date: Sun, 09 Feb 2025 15:36:59 +0000
Message-ID: <380655.patch.28d180ac2694@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/28d180ac2694b91273a652f851925b33b3d587c3
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before any invocation to LibreOffice ended up in trying to mkdir
/run/user/<uid>/libreoffice-dbus. Since the user is not a logged one and
the user not a lingering one, it always failed with a permission denied
error.

With this change, LibreOffice does execute and does not complain about
missing /proc nor permission denied.
---
 nixos/modules/services/web-apps/stirling-pdf.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index d3559387f776..726bdf01896c 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -75,7 +75,12 @@ in
           # See https://github.com/Stirling-Tools/Stirling-PDF/blob/main/src/main/java/stirling/software/SPDF/config/ExternalAppDepConfig.java#L42
           which
           unpaper
-          libreoffice
+          # Before any invocation to LibreOffice ended up in trying to mkdir
+          # /run/user/<uid>/libreoffice-dbus. Since the user is not a logged one and
+          # the user not a lingering one, it always failed with a permission denied
+          # error.
+          # Thus, we use a libreoffice version not verifying Dbus.
+          (libreoffice.override { dbusVerify = false; })
           qpdf
           ocrmypdf
           poppler-utils
@@ -112,7 +117,7 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateUsers = true;
-        ProcSubset = "pid";
+        ProcSubset = "all"; # for libreoffice to work
         ProtectClock = true;
         ProtectControlGroups = true;
         ProtectHome = true;
