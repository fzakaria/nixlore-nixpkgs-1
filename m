From: "Oleksii Filonenko" <12615679+Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hnterm: init at 0.4
Date: Wed, 02 Oct 2024 17:04:42 +0000
Message-ID: <345976.patch.2ad87c1c12c4@nixpkgs.nixlore.dev>
In-Reply-To: <345976@nixpkgs.nixlore.dev>
References: <345976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345976/commits/2ad87c1c12c4cf534eca255b06d924459b25e3e8
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hnterm/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/hn/hnterm/package.nix

diff --git a/pkgs/by-name/hn/hnterm/package.nix b/pkgs/by-name/hn/hnterm/package.nix
new file mode 100644
index 000000000000..9bce0bb1e966
--- /dev/null
+++ b/pkgs/by-name/hn/hnterm/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  darwin,
+  ncurses,
+}:
+
+stdenv.mkDerivation {
+  pname = "hnterm";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "ggerganov";
+    repo = "hnterm";
+    rev = "v0.4";
+    hash = "sha256-VVI45T9rGX7Cf+ZAsAiXGhMTfCU6p/MBcucDx6Hdab8=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    curl
+    ncurses
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+  ]);
+
+  meta = {
+    description = "Browse Hacker News interactively in your terminal";
+    homepage = "https://github.com/ggerganov/hnterm";
+    license = lib.licenses.mit;
+    mainProgram = "hnterm";
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+  };
+}
