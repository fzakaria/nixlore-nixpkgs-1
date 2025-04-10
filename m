From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rpclib: init at 2.3.0
Date: Thu, 10 Apr 2025 11:56:59 +0000
Message-ID: <397658.patch.65d159f75c82@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658/commits/65d159f75c82f977eb405b40b3315857db5bb7db
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpclib/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpclib/package.nix

diff --git a/pkgs/by-name/rp/rpclib/package.nix b/pkgs/by-name/rp/rpclib/package.nix
new file mode 100644
index 000000000000..d055c060cce9
--- /dev/null
+++ b/pkgs/by-name/rp/rpclib/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rpclib";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rpclib";
+    repo = "rpclib";
+    rev = "v${finalAttrs.version}";
+    sha256 = "0dlbkl47zd2fkxwbn93w51wmvfr8ssp4zribn5wi4cpiky44a4g9";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "RPC library for C++, providing both a client and server implementation";
+    homepage = "https://github.com/rpclib/rpclib/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tmplt ];
+  };
+})
