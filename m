From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pgpubsub: init at 1.3.1
Date: Fri, 04 Jul 2025 07:03:45 +0000
Message-ID: <422315.patch.1af6b1abf4d8@nixpkgs.nixlore.dev>
In-Reply-To: <422315@nixpkgs.nixlore.dev>
References: <422315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422315/commits/1af6b1abf4d89a3feaf49592d7f01b32c74768e1
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: themadbit <marktanui75@gmail.com>
---
 .../django-pgpubsub/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pgpubsub/default.nix

diff --git a/pkgs/development/python-modules/django-pgpubsub/default.nix b/pkgs/development/python-modules/django-pgpubsub/default.nix
new file mode 100644
index 000000000000..b9498dc50260
--- /dev/null
+++ b/pkgs/development/python-modules/django-pgpubsub/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  django,
+  django-pgtrigger,
+}:
+
+buildPythonPackage rec {
+  pname = "django-pgpubsub";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PaulGilmartin";
+    repo = "django-pgpubsub";
+    tag = version;
+    hash = "sha256-Gl6NfBaoj3WKLHwJElbb27CYVQ83s3f86NUOZE7lHCk=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace 'poetry.masonry.api' 'poetry.core.masonry.api' \
+    --replace 'poetry>=1.1.13' 'poetry-core>=1.0.0' \
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    django-pgtrigger
+  ];
+
+  pythonImportsCheck = [ "pgpubsub" ];
+
+  meta = {
+    description = "Lightweight background tasks using Django Channels and PostgreSQL NOTIFY/LISTEN";
+    homepage = "https://github.com/PaulGilmartin/django-pgpubsub";
+    changelog = "https://github.com/PaulGilmartin/django-pgpubsub/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a11e205415..c64a2978ffa0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3939,6 +3939,8 @@ self: super: with self; {
 
   django-pglocks = callPackage ../development/python-modules/django-pglocks { };
 
+  django-pgpubsub = callPackage ../development/python-modules/django-pgpubsub { };
+
   django-pgtrigger = callPackage ../development/python-modules/django-pgtrigger { };
 
   django-phonenumber-field = callPackage ../development/python-modules/django-phonenumber-field { };
