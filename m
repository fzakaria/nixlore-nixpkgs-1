From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] opensmtpd-filter-rspamd: migrate to by-name
Date: Sun, 26 Jan 2025 08:10:32 +0000
Message-ID: <376913.patch.dc8c84ce28f9@nixpkgs.nixlore.dev>
In-Reply-To: <376913@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913/commits/dc8c84ce28f953140e5b051539e02467bcef5fd2
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opensmtpd-filter-rspamd/package.nix    | 32 +++++++++++++++++++
 pkgs/servers/mail/opensmtpd/filter-rspamd.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/op/opensmtpd-filter-rspamd/package.nix
 delete mode 100644 pkgs/servers/mail/opensmtpd/filter-rspamd.nix

diff --git a/pkgs/by-name/op/opensmtpd-filter-rspamd/package.nix b/pkgs/by-name/op/opensmtpd-filter-rspamd/package.nix
new file mode 100644
index 000000000000..0cba39036ffe
--- /dev/null
+++ b/pkgs/by-name/op/opensmtpd-filter-rspamd/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "opensmtpd-filter-rspamd";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "poolpOrg";
+    repo = "filter-rspamd";
+    rev = "v${version}";
+    sha256 = "sha256-Ud1irvEyYr9QDsm2PsnWoWkXoDH0WWeH73k/IbLrVf4=";
+  };
+
+  vendorHash = "sha256-sNF2c+22FMvKoROkA/3KtSnRdJh4YZLaIx35HD896HI=";
+
+  passthru.tests = {
+    opensmtpd-rspamd-integration = nixosTests.opensmtpd-rspamd;
+  };
+
+  meta = with lib; {
+    description = "OpenSMTPD filter integration for the Rspamd daemon";
+    homepage = "https://github.com/poolpOrg/filter-rspamd";
+    license = licenses.isc;
+    maintainers = with maintainers; [ Flakebi ];
+    mainProgram = "filter-rspamd";
+  };
+}
diff --git a/pkgs/servers/mail/opensmtpd/filter-rspamd.nix b/pkgs/servers/mail/opensmtpd/filter-rspamd.nix
deleted file mode 100644
index 0cba39036ffe..000000000000
--- a/pkgs/servers/mail/opensmtpd/filter-rspamd.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "opensmtpd-filter-rspamd";
-  version = "0.1.8";
-
-  src = fetchFromGitHub {
-    owner = "poolpOrg";
-    repo = "filter-rspamd";
-    rev = "v${version}";
-    sha256 = "sha256-Ud1irvEyYr9QDsm2PsnWoWkXoDH0WWeH73k/IbLrVf4=";
-  };
-
-  vendorHash = "sha256-sNF2c+22FMvKoROkA/3KtSnRdJh4YZLaIx35HD896HI=";
-
-  passthru.tests = {
-    opensmtpd-rspamd-integration = nixosTests.opensmtpd-rspamd;
-  };
-
-  meta = with lib; {
-    description = "OpenSMTPD filter integration for the Rspamd daemon";
-    homepage = "https://github.com/poolpOrg/filter-rspamd";
-    license = licenses.isc;
-    maintainers = with maintainers; [ Flakebi ];
-    mainProgram = "filter-rspamd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a7caef1a887..3b39004e6779 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12101,7 +12101,6 @@ with pkgs;
   };
 
   opensmtpd = callPackage ../servers/mail/opensmtpd { };
-  opensmtpd-filter-rspamd = callPackage ../servers/mail/opensmtpd/filter-rspamd.nix { };
 
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
