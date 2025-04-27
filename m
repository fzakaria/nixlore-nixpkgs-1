From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-tui: adopt, move to by-name, modernize
Date: Sun, 27 Apr 2025 16:08:40 +0000
Message-ID: <402310.patch.8db91291321b@nixpkgs.nixlore.dev>
In-Reply-To: <402310@nixpkgs.nixlore.dev>
References: <402310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402310/commits/8db91291321b3dfe3987fa871955de042e2810e8
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current maintainer no longer wishes to maintain the package. See the
discussion in #398440. This also moves the package to pkgs/by-name.
---
 .../instant-messengers/twitch-tui/default.nix | 49 -------------------
 pkgs/by-name/tw/twitch-tui/package.nix        | 39 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 39 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
 create mode 100644 pkgs/by-name/tw/twitch-tui/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix b/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
deleted file mode 100644
index 7e7438e873ee..000000000000
--- a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  CoreServices,
-  Security,
-  SystemConfiguration,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "twitch-tui";
-  version = "2.6.19";
-
-  src = fetchFromGitHub {
-    owner = "Xithrius";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-hA66YcxbQem9ymOu3tGA4biKUCoJ2jKnUSK+9+0P2Eg=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-DMUE3sTJEz2AxUctnjm0CkvOqMeAw5urLPZkkHvf9A8=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-      Security
-      SystemConfiguration
-    ];
-
-  meta = with lib; {
-    description = "Twitch chat in the terminal";
-    homepage = "https://github.com/Xithrius/twitch-tui";
-    changelog = "https://github.com/Xithrius/twitch-tui/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.taha ];
-    mainProgram = "twt";
-  };
-}
diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
new file mode 100644
index 000000000000..1d7f03d60ecc
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "twitch-tui";
+  version = "2.6.19";
+
+  src = fetchFromGitHub {
+    owner = "Xithrius";
+    repo = "twitch-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hA66YcxbQem9ymOu3tGA4biKUCoJ2jKnUSK+9+0P2Eg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DMUE3sTJEz2AxUctnjm0CkvOqMeAw5urLPZkkHvf9A8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "Twitch chat in the terminal";
+    homepage = "https://github.com/Xithrius/twitch-tui";
+    changelog = "https://github.com/Xithrius/twitch-tui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lordmzte ];
+    mainProgram = "twt";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 038c4fa1352b..f9beb6c3c72e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2924,10 +2924,6 @@ with pkgs;
 
   persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
 
-  twitch-tui = callPackage ../applications/networking/instant-messengers/twitch-tui {
-    inherit (darwin.apple_sdk_11_0.frameworks) Security CoreServices SystemConfiguration;
-  };
-
   inherit (import ../development/libraries/libsbsms pkgs)
     libsbsms
     libsbsms_2_0_2
