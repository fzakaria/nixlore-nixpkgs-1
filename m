From: "Ailsa Sun" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stract: init at version 0-unstable-2024-09-14
Date: Sun, 22 Sep 2024 21:42:09 +0000
Message-ID: <343811.patch.920a4562a1dd@nixpkgs.nixlore.dev>
In-Reply-To: <343811@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811/commits/920a4562a1dd520e1aed7c9bfa3ad2a806ed8c07
X-GitHub-Login: ailsa-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stract/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/st/stract/package.nix

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
new file mode 100644
index 000000000000..56587105f050
--- /dev/null
+++ b/pkgs/by-name/st/stract/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  curl,
+  fetchurl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "stract";
+  version = "0-unstable-2024-09-14";
+
+  src = fetchFromGitHub {
+    owner = "StractOrg";
+    repo = "stract";
+    rev = "21d28ea86d9ff19ccb4c25b1bdde67e5ec302d79";
+    hash = "sha256-7Uvo5+saxwTMQjfDliyOYC6j6LbpMf/FiONfX38xepI=";
+  };
+
+  cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
+
+  cargoDepsName = pname;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    curl
+  ];
+
+  meta = {
+    description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
+    homepage = "https://github.com/StractOrg/stract";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ailsa-sun ];
+  };
+}
