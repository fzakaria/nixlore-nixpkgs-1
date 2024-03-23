From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eapmd5pass: init at 1.5
Date: Sat, 23 Mar 2024 19:02:38 +0000
Message-ID: <298424.patch.86e7b60adf02@nixpkgs.nixlore.dev>
In-Reply-To: <298424@nixpkgs.nixlore.dev>
References: <298424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298424/commits/86e7b60adf025e3b3b6fe558001157153ac81f89
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eapmd5pass/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ea/eapmd5pass/package.nix

diff --git a/pkgs/by-name/ea/eapmd5pass/package.nix b/pkgs/by-name/ea/eapmd5pass/package.nix
new file mode 100644
index 000000000000..fa3a7fe1effe
--- /dev/null
+++ b/pkgs/by-name/ea/eapmd5pass/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl_1_1,
+  libpcap,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "eapmd5pass";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "joswr1ght";
+    repo = "eapmd5pass";
+    rev = "v${version}";
+    hash = "sha256-DYoily2dX/mbDFpQivGZZ/JMTIblooMzeoMw19w1Ky4=";
+  };
+
+  nativeBuildInputs = [
+    openssl_1_1
+    libpcap
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp eapmd5pass $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Brute force password selection for EAP-MD5 authentication exchanges";
+    homepage = "https://github.com/joswr1ght/eapmd5pass";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ pinpox ];
+    mainProgram = "eapmd5pass";
+    platforms = platforms.all;
+  };
+}
