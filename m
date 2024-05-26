From: "Amy Parker" <amy@amyip.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwalarmd: Init at 0.1.0
Date: Sun, 26 May 2024 23:23:48 +0000
Message-ID: <314966.patch.6757f3b00e1e@nixpkgs.nixlore.dev>
In-Reply-To: <314966@nixpkgs.nixlore.dev>
References: <314966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314966/commits/6757f3b00e1e899196447545889c870f3a8910c2
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds pwalarmd, a daemon which provides alarm clock
services with custom notification support and live command-line
configuration editing (achieved through pwalarmctl, which will
be requested for addition separately).

This patch does not add a service file, as pwalarmd is meant to
be run in user mode. Home-Manager support will be added separately
later for running pwalarmd under systemd/with declarative
configuration.

Signed-off-by: Amy Parker <amy@amyip.net>
---
 pkgs/by-name/pw/pwalarmd/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pw/pwalarmd/package.nix

diff --git a/pkgs/by-name/pw/pwalarmd/package.nix b/pkgs/by-name/pw/pwalarmd/package.nix
new file mode 100644
index 000000000000..5c3c7b489099
--- /dev/null
+++ b/pkgs/by-name/pw/pwalarmd/package.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, rustPlatform, pkg-config, alsa-lib }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pwalarmd";
+  version = "0.1.0";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ alsa-lib ];
+
+  src = fetchFromGitHub {
+    owner = "amyipdev";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-xoC1PtDQjkvoWb9x8A43ITo6xyYOv9hxH2pxiZBBvKI=";
+  };
+
+  cargoHash = "sha256-cRAFnmgvzWLFAjB7H1rU4FdxMwm0J6d76kdFPoXpPMw=";
+
+  meta = with lib; {
+    description = "Background CLI-based alarm system for *nix";
+    longDescription = ''
+      pwalarmd is a command-line (daemon-based) alarm system.
+      It has extensive configuration and personalization, PulseAudio
+      and PipeWire support, and supports live configuration changes.
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = platforms.all;
+    badPlatforms = [ platforms.darwin ];
+    maintainers = with maintainers; [ amyipdev ];
+  };
+}
