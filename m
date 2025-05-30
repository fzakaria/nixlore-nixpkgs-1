From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] usnparser: init at 4.1.6
Date: Fri, 30 May 2025 15:29:30 +0000
Message-ID: <412378.patch.428edbdcf725@nixpkgs.nixlore.dev>
In-Reply-To: <412378@nixpkgs.nixlore.dev>
References: <412378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412378/commits/428edbdcf725346b20f9e38d2c632a032b07f1ae
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usnparser/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/us/usnparser/package.nix

diff --git a/pkgs/by-name/us/usnparser/package.nix b/pkgs/by-name/us/usnparser/package.nix
new file mode 100644
index 000000000000..586cacc50656
--- /dev/null
+++ b/pkgs/by-name/us/usnparser/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "usnparser";
+  version = "4.1.6";
+
+  src = fetchFromGitHub {
+    owner = "PoorBillionaire";
+    repo = "USN-Journal-Parser";
+    rev = "3f10012215223fc1e03a48c08019cc87c45581cf";
+    hash = "sha256-j8i9TYwtc5P4epeJmcvAOP5SoNEvmT1EPM2Zo7VZNnk=";
+  };
+
+  meta = {
+    description = "A Python script to parse the NTFS USN Journal";
+    homepage = "https://github.com/PoorBillionaire/USN-Journal-Parser";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "usn";
+  };
+}
