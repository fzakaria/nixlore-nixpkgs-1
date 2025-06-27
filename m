From: "evolve" <elivanoa5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] local-content-share: init at 31
Date: Fri, 27 Jun 2025 13:07:47 +0000
Message-ID: <420524.patch.e0e3180f6b8f@nixpkgs.nixlore.dev>
In-Reply-To: <420524@nixpkgs.nixlore.dev>
References: <420524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420524/commits/e0e3180f6b8f47658c6691751bc61d4a044f7811
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add local-content-share, a simple self-hosted app for storing/sharing text snippets and files in your local network with no setup on client devices.
---
 .../lo/local-content-share/package.nix        | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/lo/local-content-share/package.nix

diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
new file mode 100644
index 000000000000..1cf21a1d6270
--- /dev/null
+++ b/pkgs/by-name/lo/local-content-share/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "local-content-share";
+  version = "31";
+
+  src = fetchFromGitHub {
+    owner = "Tanq16";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-BVO804Ndjbg4uEE1bufZcGZxEVdraV29LJ6yBWXTakA=";
+  };
+
+  vendorHash = null;
+
+  doCheck = false;
+
+  meta = {
+    description = "Storing/sharing text/files in your local network with no setup on client devices";
+    homepage = "https://github.com/Tanq16/local-content-share";
+    license = lib.licenses.mit;
+    mainProgram = "local-content-share";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ e-v-o-l-v-e ];
+  };
+})
