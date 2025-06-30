From: "e-v-o-l-v-e" <megninpreiss.ivanoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] local-content-share: init at 31
Date: Mon, 30 Jun 2025 19:48:30 +0000
Message-ID: <421331.patch.9ffc4b48305c@nixpkgs.nixlore.dev>
In-Reply-To: <421331@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331/commits/9ffc4b48305c4d2646f210ed7f38377795387b87
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lo/local-content-share/package.nix        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/lo/local-content-share/package.nix

diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
new file mode 100644
index 000000000000..40ed96947db4
--- /dev/null
+++ b/pkgs/by-name/lo/local-content-share/package.nix
@@ -0,0 +1,31 @@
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
+    repo = "local-content-share";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BVO804Ndjbg4uEE1bufZcGZxEVdraV29LJ6yBWXTakA=";
+  };
+
+  vendorHash = null;
+
+  # no test file in upstream
+  doCheck = false;
+
+  meta = {
+    description = "Storing/sharing text/files in your local network with no setup on client devices";
+    homepage = "https://github.com/Tanq16/local-content-share";
+    license = lib.licenses.mit;
+    mainProgram = "local-content-share";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ e-v-o-l-v-e ];
+  };
+})
