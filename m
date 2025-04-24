From: "Pasquale Di Maria" <p.dimaria@onetcall.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] n26: init at unstable-2025-04-24
Date: Thu, 24 Apr 2025 21:09:37 +0000
Message-ID: <401558.patch.4a2d572e28a7@nixpkgs.nixlore.dev>
In-Reply-To: <401558@nixpkgs.nixlore.dev>
References: <401558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401558/commits/4a2d572e28a7692cea756f01077a0727274a4347
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n26/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/n2/n26/package.nix

diff --git a/pkgs/by-name/n2/n26/package.nix b/pkgs/by-name/n2/n26/package.nix
new file mode 100644
index 000000000000..facba24572b1
--- /dev/null
+++ b/pkgs/by-name/n2/n26/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "n26";
+  version = "unstable-2025-04-24";
+
+  src = fetchFromGitHub {
+    owner = "pasqui23";
+    repo = "n26";
+    rev = "ef079c2804f73dac053d02b22de64f4d1d96d9c2";
+    hash = "sha256-COEUdm2AJKgAru+FWL72o+prkjwRsFygrO0Zas4GMJE=";
+  };
+
+  vendorHash = "sha256-7f5Ok8iqcGLZnUXwiIEDklQPFynklmmWxg/xbOv0qHc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "API and CLI to get information of your N26 account";
+    homepage = "https://github.com/pasqui23/n26";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pasqui23 ];
+    mainProgram = "n26";
+  };
+}
