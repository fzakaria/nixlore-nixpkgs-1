From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] psimd: init at 0-stable-2020-06-17
Date: Fri, 20 Sep 2024 14:49:55 +0000
Message-ID: <343281.patch.edaaaa2ceb09@nixpkgs.nixlore.dev>
In-Reply-To: <343281@nixpkgs.nixlore.dev>
References: <343281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343281/commits/edaaaa2ceb09e080216b85a0b46f3683125910e9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psimd/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ps/psimd/package.nix

diff --git a/pkgs/by-name/ps/psimd/package.nix b/pkgs/by-name/ps/psimd/package.nix
new file mode 100644
index 000000000000..82a5be2867cc
--- /dev/null
+++ b/pkgs/by-name/ps/psimd/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "psimd";
+  version = "0-stable-2020-06-17";
+
+  src = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "psimd";
+    rev = "072586a71b55b7f8c584153d223e95687148a900";
+    hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  
+  meta = {
+    description = "Portable 128-bit SIMD intrinsics";
+    homepage = "https://github.com/Maratyszcza/psimd";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 tmayoff ];
+  };
+}
