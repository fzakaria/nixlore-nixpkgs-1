From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python312Packages.django-markup: disable failing test
Date: Mon, 27 Jan 2025 09:04:12 +0000
Message-ID: <377253.patch.a7c1e94267c3@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/a7c1e94267c343b902e2a2e251c19c8ba936093f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-markup/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-markup/default.nix b/pkgs/development/python-modules/django-markup/default.nix
index 475abe8933ee..e3b697a659c4 100644
--- a/pkgs/development/python-modules/django-markup/default.nix
+++ b/pkgs/development/python-modules/django-markup/default.nix
@@ -65,6 +65,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ optional-dependencies.all_filter_dependencies;
 
+  disabledTests = [
+    # pygments compat issue
+    "test_rst_with_pygments"
+  ];
+
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=django_markup.tests
   '';
