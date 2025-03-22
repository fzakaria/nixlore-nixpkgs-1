From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gofaxip: init at 1.4-2
Date: Sat, 22 Mar 2025 00:55:53 +0000
Message-ID: <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
In-Reply-To: <391990@nixpkgs.nixlore.dev>
References: <391990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391990/commits/ee98c16f27a670f5cd9d627382958276be2db27f
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/go/gofaxip/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/go/gofaxip/package.nix

diff --git a/pkgs/by-name/go/gofaxip/package.nix b/pkgs/by-name/go/gofaxip/package.nix
new file mode 100644
index 000000000000..6f9841cae4c9
--- /dev/null
+++ b/pkgs/by-name/go/gofaxip/package.nix
@@ -0,0 +1,35 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gofaxip";
+  version = "1.4-2";
+
+  src = fetchFromGitHub {
+    owner = "gonicus";
+    repo = "gofaxip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fo/sNXE/GdTImg0Kd3QxWDlpJgN2OJNxX2YjL50kzW0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  env.CI = "1";
+
+  meta = {
+    description = "T.38 backend for HylaFAX using FreeSWITCH";
+    homepage = "https://github.com/gonicus/gofaxip";
+    changelog = "https://github.com/gonicus/gofaxip/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ annaaurora ];
+  };
+})
