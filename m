From: "Julius Rickert" <git@juliusrickert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudprober: init at 0.14.0
Date: Mon, 12 May 2025 12:44:15 +0000
Message-ID: <406437.patch.1006aa8448ce@nixpkgs.nixlore.dev>
In-Reply-To: <406437@nixpkgs.nixlore.dev>
References: <406437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406437/commits/1006aa8448ce76a35f17aebffcfacd614ad5d380
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudprober/package.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudprober/package.nix

diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
new file mode 100644
index 000000000000..6526478a7601
--- /dev/null
+++ b/pkgs/by-name/cl/cloudprober/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "cloudprober";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudprober";
+    repo = "cloudprober";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t32mALyxtapPSzf/pNG0MGS2jjq0Dwm31qQZAlZI5zE=";
+  };
+  vendorHash = "sha256-u/glcoLlNXDEWFblnuvRHK9mUNCXTsfcWR+FDsJeOOA=";
+
+  meta = with lib; {
+    description = "Active monitoring software to detect failures before your customers do";
+    mainProgram = "cloudprober";
+    homepage = "https://cloudprober.org/";
+    changelog = "https://github.com/cloudprober/cloudprober/releases/tag/${finalAttrs.src.tag}";
+    license = licenses.apsl20;
+    maintainers = with maintainers; [ juliusrickert ];
+  };
+})
