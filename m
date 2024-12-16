From: "Lenivaya" <danylo.osipchuk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] twitch-hls-client: init at unstable-2024-10-16
Date: Mon, 16 Dec 2024 17:48:37 +0000
Message-ID: <365656.patch.64fb98a809d0@nixpkgs.nixlore.dev>
In-Reply-To: <365656@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656/commits/64fb98a809d05a40b8efce83b35c942196a0850b
X-GitHub-Login: cureforpain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-hls-client/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/tw/twitch-hls-client/package.nix

diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
new file mode 100644
index 000000000000..722d188063f0
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-hls-client/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  ...
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "twitch-hls-client";
+  version = "unstable-2024-10-16";
+
+  src = fetchFromGitHub {
+    owner = "2bc4";
+    repo = "twitch-hls-client";
+    rev = "4d1b6fe71d18f7c7dbceea04a99c98db16cd0d0b";
+    hash = "sha256-ja2pFmJNFfNMaNlkgvfxCFYyuVup6CgIEhnbzyk/kro=";
+  };
+
+  cargoHash = "sha256-XL/LSEhWZB7p9wgisKcGWDknEvNNFje5WLQazS1730o=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  meta = with lib; {
+    description = "Minimal CLI client for watching/recording Twitch streams";
+    homepage = "https://github.com/2bc4/twitch-hls-client.git";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ lenivaya ];
+    mainProgram = "twitch-hls-client";
+  };
+}
