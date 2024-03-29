From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notepad-next: init at 0.7
Date: Fri, 29 Mar 2024 14:52:03 +0000
Message-ID: <300014.patch.bb15401b6649@nixpkgs.nixlore.dev>
In-Reply-To: <300014@nixpkgs.nixlore.dev>
References: <300014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300014/commits/bb15401b66496fb03767996c61c13e689ccd1c88
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notepad-next/package.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/no/notepad-next/package.nix

diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
new file mode 100644
index 000000000000..37b19f8ed49f
--- /dev/null
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notepad-next";
+  version = "0.7";
+
+  src = fetchFromGitHub {
+    owner = "dail8859";
+    repo = "NotepadNext";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-I2bS8oT/TGf6fuXpTwOKo2MaUo0jLFIU/DfW9h1toOk=";
+    fetchSubmodules = true;
+  };
+
+  meta = with lib; {
+    description = "A cross-platform, reimplementation of Notepad";
+    homepage = "https://github.com/dail8859/NotepadNext";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ arthsmn ];
+    mainProgram = "NotepadNext";
+    platforms = platforms.all;
+  };
+})
