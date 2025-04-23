From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.rendez: init at 1.2.1-unstable-2025-04-20
Date: Wed, 23 Apr 2025 12:40:47 +0000
Message-ID: <401111.patch.ef86edfcf172@nixpkgs.nixlore.dev>
In-Reply-To: <401111@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111/commits/ef86edfcf1724fa802c4f1f3aab4f4eba6d26172
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rendez/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/rendez/default.nix

diff --git a/pkgs/development/python-modules/rendez/default.nix b/pkgs/development/python-modules/rendez/default.nix
new file mode 100644
index 000000000000..18d5508a6f94
--- /dev/null
+++ b/pkgs/development/python-modules/rendez/default.nix
@@ -0,0 +1,59 @@
+{
+  asgiref,
+  buildPythonPackage,
+  click,
+  cryptography,
+  fetchgit,
+  flask,
+  flit-core,
+  highctidh,
+  ifaddr,
+  lib,
+  pymonocypher,
+  pysocks,
+  requests,
+  stem,
+  toml,
+  unittestCheckHook,
+}:
+buildPythonPackage {
+  pname = "rendez";
+  version = "1.2.1-unstable-2025-04-20";
+
+  src = fetchgit {
+    url = "https://codeberg.org/rendezvous/reunion.git";
+    rev = "070fff7bcd233afde008b222413c6d757ee4b9a7";
+    hash = "sha256-5aHHSeydDUA/Umf6YCzywVaTdmuLIu6RSCJuypUKWcQ=";
+  };
+
+  pyproject = true;
+  nativeBuildInputs = [ flit-core ];
+
+  dependencies = [
+    asgiref
+    click
+    cryptography
+    flask
+    flask.optional-dependencies.async
+    highctidh
+    ifaddr
+    pymonocypher
+    pysocks
+    requests
+    stem
+    toml
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "rendez" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = with lib; {
+    description = "The reference implementation of the REUNION cryptographic redezvous protocol";
+    homepage = "https://codeberg.org/rendezvous/reunion";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mightyiam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65b3b342913d..b8736c54a5e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14764,6 +14764,8 @@ self: super: with self; {
 
   rencode = callPackage ../development/python-modules/rencode { };
 
+  rendez = callPackage ../development/python-modules/rendez { };
+
   reno = callPackage ../development/python-modules/reno { };
 
   renson-endura-delta = callPackage ../development/python-modules/renson-endura-delta { };
