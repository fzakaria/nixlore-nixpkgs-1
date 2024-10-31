From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yopass-ng: init at 0.0.22
Date: Thu, 31 Oct 2024 09:45:24 +0000
Message-ID: <352574.patch.3926810ed7f1@nixpkgs.nixlore.dev>
In-Reply-To: <352574@nixpkgs.nixlore.dev>
References: <352574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352574/commits/3926810ed7f1f3d354bc36beaa283a5a2986a34a
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yopass-ng/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/yo/yopass-ng/package.nix

diff --git a/pkgs/by-name/yo/yopass-ng/package.nix b/pkgs/by-name/yo/yopass-ng/package.nix
new file mode 100644
index 000000000000..4d670103c78b
--- /dev/null
+++ b/pkgs/by-name/yo/yopass-ng/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "yopass-ng";
+  version = "0.0.22";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "yopass-ng";
+    rev = "v${version}";
+    hash = "sha256-4ixlEa/ElCWxsD7eBErlq7e0CccwXTiVGb0wFfz8Saw=";
+  };
+
+  vendorHash = "sha256-59xKYXd7XjU/go64alrho6o/k1+VhjpP/lTIpxO+h6U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/paepckehh/yopass-ng/releases/tag/v${version}";
+    homepage = "https://paepcke.de/yopass-ng";
+    description = "Selfhosted secret sharing service, as convenient, all-in-one embedded, multilingual, hardened single binary";
+    license = lib.licenses.bsd3;
+    mainProgram = "yopass-ng";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
