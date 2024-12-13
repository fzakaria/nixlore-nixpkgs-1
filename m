From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catbox: init at 0.2.2
Date: Fri, 13 Dec 2024 12:19:52 +0000
Message-ID: <364887.patch.45563684e3db@nixpkgs.nixlore.dev>
In-Reply-To: <364887@nixpkgs.nixlore.dev>
References: <364887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364887/commits/45563684e3db88a42b4f97020fb96cdb2f4283d1
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catbox/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ca/catbox/package.nix

diff --git a/pkgs/by-name/ca/catbox/package.nix b/pkgs/by-name/ca/catbox/package.nix
new file mode 100644
index 000000000000..e4bc2f051931
--- /dev/null
+++ b/pkgs/by-name/ca/catbox/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "catbox";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "konimarti";
+    repo = "catbox";
+    tag = "v${version}";
+    hash = "sha256-mLjrHDc8Sn/cHYc8VbrC0YMVVCKyhiYHVzE5kvMergc=";
+  };
+
+  vendorHash = "sha256-mbxZUCxkPhgIzUUgiQ1P1z6Zgs0UaVnm+erW60AIIH8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pipe mbox messages into shell commands";
+    homepage = "https://github.com/konimarti/catbox";
+    license = lib.licenses.mit;
+    mainProgram = "catbox";
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
