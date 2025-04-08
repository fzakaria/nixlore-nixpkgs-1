From: "Nurali Aslanbekov" <ilarvne@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggh: init at 0.1.4
Date: Tue, 08 Apr 2025 12:25:12 +0000
Message-ID: <397074.patch.6b8731509e7d@nixpkgs.nixlore.dev>
In-Reply-To: <397074@nixpkgs.nixlore.dev>
References: <397074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397074/commits/6b8731509e7d59a9c458bdc55eb51b7ac45fe3c6
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggh/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gg/ggh/package.nix

diff --git a/pkgs/by-name/gg/ggh/package.nix b/pkgs/by-name/gg/ggh/package.nix
new file mode 100644
index 000000000000..ecd85026f9ff
--- /dev/null
+++ b/pkgs/by-name/gg/ggh/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ggh";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "byawitz";
+    repo = "ggh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-itNx/AcLUQCH99ZCOXiXPWNg3mx+UhHepidqmzPY8Oc=";
+  };
+
+  vendorHash = "sha256-WPPjpxCD3WA3E7lx5+DPvG31p8djera5xRn980eaJT8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Recall your SSH sessions (also search your SSH config file)";
+    homepage = "https://github.com/byawitz/ggh";
+    changelog = "https://github.com/byawitz/ggh/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ilarvne ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ggh";
+  };
+})
