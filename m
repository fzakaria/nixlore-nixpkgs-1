From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Sun, 22 Dec 2024 23:38:23 +0000
Message-ID: <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
In-Reply-To: <367491@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491/commits/a60d20ee7591e7cf269901065d7313b64863e443
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chime/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/chime/default.nix

diff --git a/pkgs/development/python-modules/chime/default.nix b/pkgs/development/python-modules/chime/default.nix
new file mode 100644
index 000000000000..d80af24fc3f8
--- /dev/null
+++ b/pkgs/development/python-modules/chime/default.nix
@@ -0,0 +1,40 @@
+{
+  alsa-utils,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  stdenv,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage {
+  pname = "chime";
+  version = "0.7-unstable-2023-03-06";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MaxHalford";
+    repo = "chime";
+    rev = "083654b8886463acaff64f72224081a10260373b";
+    hash = "sha256-t+ri/1JuczUFP7txRU8+5MaETMcsjLnuXbacJMzGf98=";
+  };
+
+  build-system = [ poetry-core ];
+
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-utils ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  postInstall = ''
+    substituteInPlace $out/bin/chime \
+      --replace "/usr/lib/syslinux" "${alsa-utils}/bin/aplay" \
+  '';
+
+  meta = {
+    description = "Python sound notifications made easy";
+    homepage = "https://github.com/MaxHalford/chime";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ PopeRigby ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59c777b281b3..48d0419f0b50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2560,6 +2560,8 @@ self: super: with self; {
 
   chex = callPackage ../development/python-modules/chex { };
 
+  chime = callPackage ../development/python-modules/chime { };
+
   chirpstack-api = callPackage ../development/python-modules/chirpstack-api { };
 
   chispa = callPackage ../development/python-modules/chispa { };
