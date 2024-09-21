From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.async-cache: init at 1.1.1
Date: Sat, 21 Sep 2024 21:39:23 +0000
Message-ID: <343585.patch.3d2e6103c8b7@nixpkgs.nixlore.dev>
In-Reply-To: <343585@nixpkgs.nixlore.dev>
References: <343585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343585/commits/3d2e6103c8b74038996c905844a6eb048c2cd78c
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-cache/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/async-cache/default.nix

diff --git a/pkgs/development/python-modules/async-cache/default.nix b/pkgs/development/python-modules/async-cache/default.nix
new file mode 100644
index 000000000000..d54fb2d48c7a
--- /dev/null
+++ b/pkgs/development/python-modules/async-cache/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "async-cache";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "iamsinghrajat";
+    repo = "async-cache";
+    rev = "9925f07920e6b585dc6345f49b7f477b3e1b8c2c"; # doesn't tag releases :(
+    hash = "sha256-AVSdtWPs1c8AE5PNOq+BdXzBXkI0aeFVzxxPl/ATyU0=";
+  };
+
+  meta = with lib; {
+    description = "Caching solution for asyncio";
+    homepage = "https://github.com/iamsinghrajat/async-cache";
+    license = licenses.mit;
+    maintainers = [ maintainers.lukegb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a963b83d6dae..4fd1d0c3a669 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -902,6 +902,8 @@ self: super: with self; {
 
   asyncarve = callPackage ../development/python-modules/asyncarve { };
 
+  async-cache = callPackage ../development/python-modules/async-cache { };
+
   async-dns = callPackage ../development/python-modules/async-dns { };
 
   async-generator = callPackage ../development/python-modules/async-generator { };
