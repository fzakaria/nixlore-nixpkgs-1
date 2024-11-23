From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-upgrade: init at 1.22.2
Date: Sat, 23 Nov 2024 11:57:59 +0000
Message-ID: <358407.patch.5bce789587fe@nixpkgs.nixlore.dev>
In-Reply-To: <358407@nixpkgs.nixlore.dev>
References: <358407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358407/commits/5bce789587fe6f7b7f933cf54b003e10f70e8eed
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/django-upgrade/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/dj/django-upgrade/package.nix

diff --git a/pkgs/by-name/dj/django-upgrade/package.nix b/pkgs/by-name/dj/django-upgrade/package.nix
new file mode 100644
index 000000000000..d190c11e5f3c
--- /dev/null
+++ b/pkgs/by-name/dj/django-upgrade/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "django-upgrade";
+  version = "1.22.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "django-upgrade";
+    tag = version;
+    hash = "sha256-QhowVqvN1kODKFLp2uA9CXLWqNJl1p5kC5z4rjRqKNk=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.tokenize-rt ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  pythonImportsCheck = [ "django_upgrade" ];
+
+  meta = {
+    description = "Automatically upgrade your Django projects";
+    homepage = "https://github.com/adamchainz/django-upgrade";
+    changelog = "https://github.com/adamchainz/django-upgrade/blob/${version}/CHANGELOG.rst";
+    mainProgram = "django-upgrade";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kalekseev ];
+  };
+}
