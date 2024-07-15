From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] librime-lua: init at 0-unstable-2024-05-19
Date: Mon, 15 Jul 2024 13:38:19 +0000
Message-ID: <327372.patch.bdec5a33ea6d@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/bdec5a33ea6d07ec2cde9f96a4be4c33d1d40ca2
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/librime-lua/package.nix

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
new file mode 100644
index 000000000000..887ec14ff0f4
--- /dev/null
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  lua,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "librime-lua";
+  version = "0-unstable-2024-05-19";
+
+  src = fetchFromGitHub {
+    owner = "hchunhui";
+    repo = "librime-lua";
+    rev = "7be6974b6d81c116bba39f6707dc640f6636fa4e";
+    hash = "sha256-jsrnAFE99d0U0LdddTL7G1p416qJfSNR935TZFH3Swk=";
+  };
+
+  propagatedBuildInputs = [ lua ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp --archive --verbose src/ $out
+    install --mode=644 --verbose --target-directory=$out CMakeLists.txt  LICENSE  README.md
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Extending RIME with Lua scripts";
+    homepage = "https://github.com/hchunhui/librime-lua";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ linj xddxdd ];
+  };
+}
