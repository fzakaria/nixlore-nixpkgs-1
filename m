From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smag: init at 0.7.0
Date: Sat, 10 Feb 2024 10:26:25 +0000
Message-ID: <287720.patch.a94befefbaa4@nixpkgs.nixlore.dev>
In-Reply-To: <287720@nixpkgs.nixlore.dev>
References: <287720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287720/commits/a94befefbaa413bfcb599b23d7671bfe7062b08f
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smag/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sm/smag/package.nix

diff --git a/pkgs/by-name/sm/smag/package.nix b/pkgs/by-name/sm/smag/package.nix
new file mode 100644
index 000000000000..652c81f20682
--- /dev/null
+++ b/pkgs/by-name/sm/smag/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+let
+  version = "0.7.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "smag";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "aantn";
+    repo = "smag";
+    rev = "v${version}";
+    sha256 = "sha256-PdrK4kblXju23suMe3nYFT1KEbyQu4fwP/XTb2kV1fs=";
+  };
+
+  cargoHash = "sha256-SX6tOodmB0usM0laOt8mjIINPYbzHI4gyUhsR21Oqrw=";
+
+  meta = with lib; {
+    description = "Show Me A Graph - Command Line Graph Tool";
+    homepage = "https://github.com/aantn/smag";
+    changelog = "https://github.com/aantn/smag/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mightyiam ];
+  };
+}
