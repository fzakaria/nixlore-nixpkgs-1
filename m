From: "iko" <mail@iko.soy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggh: init at 0.1.4
Date: Tue, 08 Apr 2025 12:47:40 +0000
Message-ID: <397078.patch.449d8229f50b@nixpkgs.nixlore.dev>
In-Reply-To: <397078@nixpkgs.nixlore.dev>
References: <397078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397078/commits/449d8229f50b3eabf64526b04ebd3b1b2a881a59
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggh/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/gg/ggh/package.nix

diff --git a/pkgs/by-name/gg/ggh/package.nix b/pkgs/by-name/gg/ggh/package.nix
new file mode 100644
index 000000000000..9decec5b03d7
--- /dev/null
+++ b/pkgs/by-name/gg/ggh/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "ggh";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "byawitz";
+    repo = "ggh";
+    tag = "v${version}";
+    hash = "sha256-itNx/AcLUQCH99ZCOXiXPWNg3mx+UhHepidqmzPY8Oc=";
+  };
+
+  vendorHash = "sha256-WPPjpxCD3WA3E7lx5+DPvG31p8djera5xRn980eaJT8=";
+
+  meta = {
+    description = "Recall your SSH sessions (also search your SSH config file)";
+    license = lib.licenses.asl20;
+    mainProgram = "ggh";
+    homepage = "https://github.com/byawitz/ggh";
+    maintainers = with lib.maintainers; [ ilyakooo0 ];
+  };
+}
