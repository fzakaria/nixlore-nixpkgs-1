From: "TheColorman" <github@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heliocron: init at 0.8.1
Date: Mon, 02 Sep 2024 04:48:04 +0000
Message-ID: <338936.patch.353b8c3ad389@nixpkgs.nixlore.dev>
In-Reply-To: <338936@nixpkgs.nixlore.dev>
References: <338936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338936/commits/353b8c3ad3897048d824ecfea65ddfa665cfb969
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line application for delaying execution of other commands relative to sunrise and sunset

https://github.com/mfreeborn/heliocron
---
 pkgs/by-name/he/heliocron/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/he/heliocron/package.nix

diff --git a/pkgs/by-name/he/heliocron/package.nix b/pkgs/by-name/he/heliocron/package.nix
new file mode 100644
index 000000000000..00ca02f3c5b3
--- /dev/null
+++ b/pkgs/by-name/he/heliocron/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "heliocron";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "mfreeborn";
+    repo = "heliocron";
+    rev = "v${version}";
+    hash = "sha256-5rzFz29Bpy2GR6bEt2DdCq9RtpdcY3SK/KnZrBrHUvk=";
+  };
+
+  cargoHash = "sha256-RjYE2TBvHnBgiwJi/Ys+wAmJoMHJuimcD07FOqwkcis=";
+
+  meta = {
+    description = "Execute tasks relative to sunset, sunrise and other solar events";
+    longDescription = "A simple command line application that integrates with `cron` to execute tasks relative to sunset, sunrise and other such solar events.";
+    homepage = "https://github.com/mfreeborn/heliocron";
+    changelog = "https://github.com/mfreeborn/heliocron/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ TheColorman ];
+    mainProgram = "heliocron";
+    platforms = lib.platforms.linux;
+  };
+}
