From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neonmodem: init at 1.0.4
Date: Wed, 21 Feb 2024 18:30:33 +0000
Message-ID: <290467.patch.66563e14b962@nixpkgs.nixlore.dev>
In-Reply-To: <290467@nixpkgs.nixlore.dev>
References: <290467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290467/commits/66563e14b962c37f06586df5d15297ef21be23a4
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mrusme/neonmodem
Closes #290386
---
 pkgs/by-name/ne/neonmodem/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ne/neonmodem/package.nix

diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
new file mode 100644
index 000000000000..6eba63abdf02
--- /dev/null
+++ b/pkgs/by-name/ne/neonmodem/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "neonmodem";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "mrusme";
+    repo = "neonmodem";
+    rev = "v${version}";
+    hash = "sha256-gc3uPck+2ecqpRtnkvjlTX6H4Dsvn4iynhZEJsNO1bo=";
+  };
+
+  vendorHash = "sha256-EGltrOKPHpgRNYspIv7LuGJ6SvCtp7TGap/DBa8yHZg=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "A BBS-style command line client for many backends";
+    homepage = "https://github.com/mrusme/neonmodem";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "neonmodem";
+  };
+}
