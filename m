From: "Erik Alonso" <erikeah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kamp: init at 0.2.1
Date: Mon, 07 Oct 2024 13:53:29 +0000
Message-ID: <347089.patch.4fa2c2b5aa9e@nixpkgs.nixlore.dev>
In-Reply-To: <347089@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089/commits/4fa2c2b5aa9ec73b0abcc3b458cfed0e29e9fd5a
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamp/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ka/kamp/package.nix

diff --git a/pkgs/by-name/ka/kamp/package.nix b/pkgs/by-name/ka/kamp/package.nix
new file mode 100644
index 000000000000..954527213054
--- /dev/null
+++ b/pkgs/by-name/ka/kamp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kamp";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "vbauerster";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-9cakFhA9niMZ0jD0ilgCUztk4uL6wDp6zfHUJY/yLYw=";
+  };
+
+  cargoHash = "sha256-BnVV0UnXEebq1kbQvv8PkmntLK0BwrOcMxxIODpZrxc=";
+
+  postInstall = ''
+    install scripts/* -Dt $out/bin
+  '';
+
+  meta = {
+    description = "Tool to control Kakoune editor from the command line";
+    homepage = "https://github.com/vbauerster/kamp";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ erikeah ];
+    mainProgram = "kamp";
+    platforms = lib.platforms.linux;
+  };
+}
