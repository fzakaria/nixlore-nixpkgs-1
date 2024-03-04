From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] battery-notify: init
Date: Mon, 04 Mar 2024 11:31:50 +0000
Message-ID: <293211.patch.73a60f019418@nixpkgs.nixlore.dev>
In-Reply-To: <293211@nixpkgs.nixlore.dev>
References: <293211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293211/commits/73a60f019418151c4fe9847ccedc3cebe32e352e
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/battery-notify/package.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ba/battery-notify/package.nix

diff --git a/pkgs/by-name/ba/battery-notify/package.nix b/pkgs/by-name/ba/battery-notify/package.nix
new file mode 100644
index 000000000000..74711a3a450e
--- /dev/null
+++ b/pkgs/by-name/ba/battery-notify/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "battery-notify";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "cdown";
+    repo = pname;
+    rev = version;
+    hash = "sha256-RApjIccTk4xdD9kg/Km6X2lWvBd3sfTvcSoQ2saMpqc=";
+  };
+
+  cargoHash = "sha256-2p+FMbanjIWdFgov/DKYk6GfDLZWLOun6By03WtfTeU=";
+
+  meta = with lib; {
+    description = "battery-notify is a small, Linux-only program that sends notifications on changes to system or Bluetooth battery state.";
+    homepage = "https://github.com/BurntSushi/ripgrep";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ imadnyc ];
+  };
+}
