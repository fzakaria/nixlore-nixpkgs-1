From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot-plugins.gitea: init at 1.8.0
Date: Sun, 31 Dec 2023 13:42:06 +0000
Message-ID: <277919.patch.6c252ca053c6@nixpkgs.nixlore.dev>
In-Reply-To: <277919@nixpkgs.nixlore.dev>
References: <277919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277919/commits/6c252ca053c6d2708ef65027dcb9478fbfa8d371
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildbot/plugins.nix                      | 19 +++++++++++++++++++
 .../continuous-integration/buildbot/update.sh |  2 ++
 2 files changed, 21 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
index 82c1f364cfc6..de135bffcb95 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
@@ -168,4 +168,23 @@
     };
   };
 
+  gitea = buildPythonPackage rec {
+    pname = "buildbot-gitea";
+    version = "1.8.0";
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-zYcILPp42QuQyfEIzmYKV9vWf47sBAQI8FOKJlZ60yA=";
+    };
+
+    # PEP 517 issue
+    doCheck = false;
+
+    meta = with lib; {
+      homepage = "https://github.com/lab132/buildbot-gitea";
+      description = "Buildbot plugin for integration with gitea";
+      maintainers = with maintainers; [ zimbatm ];
+      license = licenses.mit;
+    };
+  };
 }
diff --git a/pkgs/development/tools/continuous-integration/buildbot/update.sh b/pkgs/development/tools/continuous-integration/buildbot/update.sh
index 3bbbfc840e44..06ef23a58553 100755
--- a/pkgs/development/tools/continuous-integration/buildbot/update.sh
+++ b/pkgs/development/tools/continuous-integration/buildbot/update.sh
@@ -12,3 +12,5 @@ nix-update --version=skip buildbot-plugins.waterfall-view
 nix-update --version=skip buildbot-plugins.grid-view
 nix-update --version=skip buildbot-plugins.wsgi-dashboards
 nix-update --version=skip buildbot-plugins.badges
+
+nix-update buildbot-plugins.gitea
