From: "Michael Meir" <michael.meir@notive.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goread: init at 1.6.5
Date: Thu, 30 May 2024 14:03:01 +0000
Message-ID: <315903.patch.ad1b97b76a29@nixpkgs.nixlore.dev>
In-Reply-To: <315903@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903/commits/ad1b97b76a2934ae7889618daab94641aa466563
X-GitHub-Login: meir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goread/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/go/goread/package.nix

diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
new file mode 100644
index 000000000000..997256dde29e
--- /dev/null
+++ b/pkgs/by-name/go/goread/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "goread";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "TypicalAM";
+    repo = "goread";
+    rev = "v${version}";
+    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
+  };
+
+  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
+
+  meta = with lib; {
+    description = "Beautiful program to read your RSS/Atom feeds right in the terminal";
+    homepage = "https://github.com/TypicalAM/goread";
+    changelog = "https://github.com/TypicalAM/goread/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    mainProgram = "goread";
+    maintainers = with maintainers; [ meir ];
+  };
+}
