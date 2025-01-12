From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trojan-go: init at 0.10.6
Date: Sun, 12 Jan 2025 06:26:49 +0000
Message-ID: <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
In-Reply-To: <373125@nixpkgs.nixlore.dev>
References: <373125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373125/commits/403aa2e8dfa47fc66b05e827e65985e5af2fefd4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/trojan-go/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tr/trojan-go/package.nix

diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
new file mode 100644
index 000000000000..40087b8834b7
--- /dev/null
+++ b/pkgs/by-name/tr/trojan-go/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "trojan-go";
+  version = "0.10.6";
+
+  src = fetchFromGitHub {
+    owner = "p4gefau1t";
+    repo = "trojan-go";
+    tag = "v${version}";
+    hash = "sha256-ZzIEKyLhHwYEWBfi6fHlCbkEImetEaRewbsHQEduB5Y=";
+  };
+
+  vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
+
+  # tests fail due to requiring networking
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Proxy mechanism to bypass GFW";
+    homepage = "https://p4gefau1t.github.io/trojan-go/";
+    changelog = "https://github.com/p4gefau1t/trojan-go/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = lib.licenses.gpl3Only;
+    mainProgram = "trojan-go";
+  };
+}
