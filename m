From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.foobot-async: fix build
Date: Tue, 13 May 2025 17:28:27 +0000
Message-ID: <406804.patch.cd2e6b282e8c@nixpkgs.nixlore.dev>
In-Reply-To: <406804@nixpkgs.nixlore.dev>
References: <406804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406804/commits/cd2e6b282e8cc1ae384afe4aa73b73c3a96a7105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/foobot-async/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/foobot-async/default.nix b/pkgs/development/python-modules/foobot-async/default.nix
index dd12bd185a95..0145b4951155 100644
--- a/pkgs/development/python-modules/foobot-async/default.nix
+++ b/pkgs/development/python-modules/foobot-async/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-QQjysk2m8QkOpLBdC8kfuoA9PcljgEwzKyrIAhxHB4c=";
   };
 
+  postPatch = ''
+    # https://github.com/reefab/foobot_async/issues/7
+    substituteInPlace foobot_async/__init__.py \
+      --replace-fail "with async_timeout.timeout" "async with async_timeout.timeout"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
