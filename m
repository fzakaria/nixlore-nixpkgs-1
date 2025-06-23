From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.python-cinderclient: disable very sensitive test which failed due to a dependency update
Date: Mon, 23 Jun 2025 13:30:25 +0000
Message-ID: <419263.patch.d449c9cae1dd@nixpkgs.nixlore.dev>
In-Reply-To: <419263@nixpkgs.nixlore.dev>
References: <419263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419263/commits/d449c9cae1dd42d95431dd7a204b98da831c2668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-cinderclient/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index ca6110b77e87..57f7915e6316 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage rec {
       cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_badrequest
       cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_overlimit
       cinderclient.tests.unit.test_shell.ShellTest.test_password_prompted
+      cinderclient.tests.unit.test_shell.TestLoadVersionedActions.test_load_versioned_actions_with_help
     ")
 
     runHook postCheck
