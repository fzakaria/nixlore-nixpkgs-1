From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-ckeditor: Add known vulnerability description following its formal deprecation in Feburary 2024
Date: Tue, 11 Feb 2025 09:59:29 +0000
Message-ID: <381117.patch.887937206d9a@nixpkgs.nixlore.dev>
In-Reply-To: <381117@nixpkgs.nixlore.dev>
References: <381117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381117/commits/887937206d9a1445185d7ca1e6d43d938ede5239
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58551a953b98371da7e5dddbb7e250a276b30ea5)
---
 .../django-ckeditor/default.nix               | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
index 5ee6e68988e3..ca3d81bc7abb 100644
--- a/pkgs/development/python-modules/django-ckeditor/default.nix
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -50,10 +50,41 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ckeditor" ];
 
   meta = with lib; {
-    description = " Django admin CKEditor integration";
+    description = "Django admin CKEditor integration";
     homepage = "https://github.com/django-ckeditor/django-ckeditor";
     changelog = "https://github.com/django-ckeditor/django-ckeditor/blob/${version}/CHANGELOG.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [ onny ];
+    knownVulnerabilities = [
+      ''
+        django-ckeditor bundles CKEditor 4.22.1 which isn’t supported anmyore and
+        which does have unfixed security issues
+
+        Existing users of django-ckeditor should consider switching to a
+        different editor such as CKEditor 5 (django-ckeditor-5), after verifying
+        that its GPL licensing terms are acceptable, or ProseMirror
+        (django-prose-mirror by the author of django-ckeditor). Support of the
+        CKEditor 4 package is provided by its upstream developers as a
+        non-free/commercial LTS package until December 2028.
+
+        Note that while there are publically known vulnerabilities for the
+        CKEditor 4 series, the exploitability of these issues depends on how
+        CKEditor is used by the given Django application.
+
+        Further information:
+
+        * List of vulnerabilites fixed in CKEditor 4.24.0-lts:
+
+          * GHSA-fq6h-4g8v-qqvm
+          * GHSA-fq6h-4g8v-qqvm
+          * GHSA-mw2c-vx6j-mg76
+
+        * The django-ckeditor deprecation notice:
+          <https://406.ch/writing/django-ckeditor/>
+
+        * The non-free/commerical CKEditor 4 LTS package:
+          <https://ckeditor.com/ckeditor-4-support/>
+      ''
+    ];
   };
 }
