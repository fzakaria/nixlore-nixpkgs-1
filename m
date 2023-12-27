From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceportal-rich-presence: init at 1.0.8
Date: Wed, 27 Dec 2023 22:40:14 +0000
Message-ID: <277194.patch.50697610739d@nixpkgs.nixlore.dev>
In-Reply-To: <277194@nixpkgs.nixlore.dev>
References: <277194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277194/commits/50697610739dc51f6d4a606ee7da928723f19f81
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ic/iceportal-rich-presence/package.nix    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ic/iceportal-rich-presence/package.nix

diff --git a/pkgs/by-name/ic/iceportal-rich-presence/package.nix b/pkgs/by-name/ic/iceportal-rich-presence/package.nix
new file mode 100644
index 000000000000..4c03f699e2ac
--- /dev/null
+++ b/pkgs/by-name/ic/iceportal-rich-presence/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "iceportal-rich-presence";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "AdriDevelopsThings";
+    repo = "iceportal-rich-presence";
+    rev = version;
+    hash = "sha256-RiSCYiG97RTUq1niA3ouF0GQz5ai3NlW6ZUEHGsHX0w=";
+  };
+
+  cargoHash = "sha256-+AIQrGcTR1a1bjgYgyczy54IxeuFLdEKwqyTZmidz1g=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  meta = with lib; {
+    description = "Show your current train ride in discord via the ICE portal api";
+    homepage = "https://github.com/AdriDevelopsThings/iceportal-rich-presence";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ marie ];
+    mainProgram = "iceportal_rich_presence";
+  };
+}
