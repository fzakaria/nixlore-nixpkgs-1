From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] relive: init at unstable-2023-12-24
Date: Sat, 17 Feb 2024 22:01:01 +0000
Message-ID: <289624.patch.6db6a433725e@nixpkgs.nixlore.dev>
In-Reply-To: <289624@nixpkgs.nixlore.dev>
References: <289624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289624/commits/6db6a433725e56a999167a098091ca158fbb9979
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AliveTeam/alive_reversing
---
 pkgs/by-name/re/relive/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/re/relive/package.nix

diff --git a/pkgs/by-name/re/relive/package.nix b/pkgs/by-name/re/relive/package.nix
new file mode 100644
index 000000000000..cca0022f9ff5
--- /dev/null
+++ b/pkgs/by-name/re/relive/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "relive";
+  version = "unstable-2023-12-24";
+
+  src = fetchFromGitHub {
+    owner = "AliveTeam";
+    repo = "alive_reversing";
+    rev = "f651f1595d5dd05bc5a5d94ef1b5b9753262d8eb";
+    hash = "sha256-4dZ4efxqdK/MJauQwQVBiz/AeqeCnEDNYwOKbDzU1gY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "Re-implementation of Oddworld: Abe's Exoddus and Oddworld: Abe's Oddysee";
+    homepage = "https://github.com/AliveTeam/alive_reversing";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "relive";
+    platforms = platforms.all;
+  };
+}
