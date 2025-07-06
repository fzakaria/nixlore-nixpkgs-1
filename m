From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-go: init at 0.2.3
Date: Sun, 06 Jul 2025 07:08:12 +0000
Message-ID: <422870.patch.0ba2a4fdae97@nixpkgs.nixlore.dev>
In-Reply-To: <422870@nixpkgs.nixlore.dev>
References: <422870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422870/commits/0ba2a4fdae9703b9a0b7e74ed4f8a38f19a015e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Application security testing framework

https://github.com/ghostsecurity/reaper
---
 pkgs/by-name/re/reaper-go/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/re/reaper-go/package.nix

diff --git a/pkgs/by-name/re/reaper-go/package.nix b/pkgs/by-name/re/reaper-go/package.nix
new file mode 100644
index 000000000000..acc4e9969f8f
--- /dev/null
+++ b/pkgs/by-name/re/reaper-go/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "reaper-go";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "ghostsecurity";
+    repo = "reaper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NXRqKO76RoxEvR7slMmUDdesRFMxDJpX/IGxoTDwJVU=";
+  };
+
+  vendorHash = "sha256-PxZ+fx5wkYuggMfpTfkc8quSssCzXdIcwjdR4qhDbqE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/ghostsecurity/reaper/version.Date=1970-01-01T00:00:00Z"
+    "-X=github.com/ghostsecurity/reaper/version.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Application security testing framework";
+    homepage = "https://github.com/ghostsecurity/reaper";
+    changelog = "https://github.com/ghostsecurity/reaper/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "reaper";
+  };
+})
