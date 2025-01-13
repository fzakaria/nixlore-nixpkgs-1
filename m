From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.homepage-dashboard: check declarative settings
Date: Mon, 13 Jan 2025 21:56:05 +0000
Message-ID: <373574.patch.07a5482caca0@nixpkgs.nixlore.dev>
In-Reply-To: <373574@nixpkgs.nixlore.dev>
References: <373574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373574/commits/07a5482caca094eeaf6f24964d7e23ccab440535
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that the custom title is used, or else we don't know that our
settings get applied.

(cherry picked from commit 9f25f899f09b55541e85cf1279c1ff116ecb2899)
---
 nixos/tests/homepage-dashboard.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/homepage-dashboard.nix b/nixos/tests/homepage-dashboard.nix
index 622c5a6e0d1a..7fb30d473e00 100644
--- a/nixos/tests/homepage-dashboard.nix
+++ b/nixos/tests/homepage-dashboard.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix (
       {
         services.homepage-dashboard = {
           enable = true;
-          settings.title = "custom";
+          settings.title = "test title rodUsEagid"; # something random/unique
         };
       };
 
@@ -38,6 +38,12 @@ import ./make-test-python.nix (
       # Ensure /etc/homepage-dashboard is created and unmanaged conf location isn't.
       managed_conf.succeed("test -d /etc/homepage-dashboard")
       managed_conf.fail("test -f /var/lib/private/homepage-dashboard/settings.yaml")
+
+      # Ensure that we see the custom title *only in the managed config*
+      page = managed_conf.succeed("curl --fail http://localhost:8082/")
+      assert "test title rodUsEagid" in page, "Custom title not found"
+      page = unmanaged_conf.succeed("curl --fail http://localhost:8082/")
+      assert "test title rodUsEagid" not in page, "Custom title found where it shouldn't be"
     '';
   }
 )
