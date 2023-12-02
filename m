From: "Kirill Kazakov" <me@kirikaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Temporary disable qtile-extras' strava widget tests
Date: Sat, 02 Dec 2023 21:02:43 +0000
Message-ID: <271753.patch.30251bcec9c0@nixpkgs.nixlore.dev>
In-Reply-To: <271753@nixpkgs.nixlore.dev>
References: <271753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271753/commits/30251bcec9c0102df67fe6e1fbe30ade645cbbc0
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for https://github.com/NixOS/nixpkgs/issues/271610
---
 pkgs/development/python-modules/qtile-extras/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 9555ef07c36a..8e9b47698ce3 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -91,6 +91,13 @@ buildPythonPackage rec {
     "test_widget_init_config"
     "test_decoration_output"
   ];
+
+  disabledTestPaths = [
+    # AttributeError: type object 'Activity' has no attribute 'RUN'
+    # https://github.com/NixOS/nixpkgs/issues/271610 
+    "test/widget/test_strava.py"
+  ];
+  
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
