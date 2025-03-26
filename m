From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] kanidm: don't log provisioned passwords via instrumentation
Date: Wed, 26 Mar 2025 21:08:57 +0000
Message-ID: <393510.patch.25a0fd832d7f@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/25a0fd832d7fec05959c0429d3b0f5b4476fe063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also make sure to test this in the related nixos test.

Fixes: CVE-2025-30205
Reported-By: Katherina Walshe-Grey <qenya@qenya.tel>
(cherry picked from commit df0193b33f1b77d4fcd7fc4f041600feabbd9333)
---
 nixos/tests/kanidm-provisioning.nix                      | 4 ++++
 pkgs/by-name/ka/kanidm/patches/1_3/recover-account.patch | 3 ++-
 pkgs/by-name/ka/kanidm/patches/1_4/recover-account.patch | 3 ++-
 pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch | 3 ++-
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/kanidm-provisioning.nix b/nixos/tests/kanidm-provisioning.nix
index 27176c2086fe..7660c15ac03c 100644
--- a/nixos/tests/kanidm-provisioning.nix
+++ b/nixos/tests/kanidm-provisioning.nix
@@ -306,6 +306,10 @@ import ./make-test-python.nix (
             provision.succeed('${specialisations}/credentialProvision/bin/switch-to-configuration test')
             provision_login("${provisionIdmAdminPassword}")
 
+            # Make sure neither password is logged
+            provision.fail("journalctl --since -10m --unit kanidm.service --grep '${provisionAdminPassword}'")
+            provision.fail("journalctl --since -10m --unit kanidm.service --grep '${provisionIdmAdminPassword}'")
+
             # Test provisioned admin pw
             out = provision.succeed("KANIDM_PASSWORD=${provisionAdminPassword} kanidm login -D admin")
             assert_contains(out, "Login Success for admin")
diff --git a/pkgs/by-name/ka/kanidm/patches/1_3/recover-account.patch b/pkgs/by-name/ka/kanidm/patches/1_3/recover-account.patch
index a344f5a2086f..5f676bdbc103 100644
--- a/pkgs/by-name/ka/kanidm/patches/1_3/recover-account.patch
+++ b/pkgs/by-name/ka/kanidm/patches/1_3/recover-account.patch
@@ -19,7 +19,8 @@ index 40c18777f..40d553b40 100644
  
      #[instrument(
          level = "info",
-         skip(self, eventid),
+-        skip(self, eventid),
++        skip(self, password, eventid),
          fields(uuid = ?eventid)
      )]
      pub(crate) async fn handle_admin_recover_account(
diff --git a/pkgs/by-name/ka/kanidm/patches/1_4/recover-account.patch b/pkgs/by-name/ka/kanidm/patches/1_4/recover-account.patch
index 1ec61301f036..312c412809d8 100644
--- a/pkgs/by-name/ka/kanidm/patches/1_4/recover-account.patch
+++ b/pkgs/by-name/ka/kanidm/patches/1_4/recover-account.patch
@@ -19,7 +19,8 @@ index 420e72c6c..5c4353116 100644
  
      #[instrument(
          level = "info",
-         skip(self, eventid),
+-        skip(self, eventid),
++        skip(self, password, eventid),
          fields(uuid = ?eventid)
      )]
      pub(crate) async fn handle_admin_recover_account(
diff --git a/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch b/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch
index 1ec61301f036..312c412809d8 100644
--- a/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch
+++ b/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch
@@ -19,7 +19,8 @@ index 420e72c6c..5c4353116 100644
  
      #[instrument(
          level = "info",
-         skip(self, eventid),
+-        skip(self, eventid),
++        skip(self, password, eventid),
          fields(uuid = ?eventid)
      )]
      pub(crate) async fn handle_admin_recover_account(
