From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] doas-keepenv: init at 1.0
Date: Tue, 06 May 2025 17:25:30 +0000
Message-ID: <404690.patch.607a992c5f94@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/607a992c5f94c44184e3176a57f38868a46499bb
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/do/doas-keepenv/package.nix

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
new file mode 100644
index 000000000000..4d5ed39f3e92
--- /dev/null
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -0,0 +1,52 @@
+{
+  pkgs ? import <nixpkgs> {}
+}:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "doas-keepenv";
+  version = "%-!";
+
+  src = fetchTarball {
+    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/%.tar.gz";
+    sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
+  };
+
+  buildInputs = [
+    pkgs.bash
+    pkgs.coreutils
+    pkgs.doas
+  ];
+
+  nativeBuildInputs = [
+    pkgs.coreutils
+    pkgs.makeWrapper
+  ];
+
+  configurePhase = ''
+  
+  '';
+
+  buildPhase = ''
+    
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/ $out/share/licenses/doas-keepenv $out/share/doc/doas-keepenv
+    install -m 755 doas-keepenv $out/bin
+    install -Dm644 LICENSE $out/share/licenses/doas-keepenv
+    install -Dm644 README.md $out/share/doc/doas-keepenv
+    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${pkgs.lib.makeBinPath [
+      pkgs.coreutils
+    ]}
+    # don't add doas to path, 'cause we need the wrapper to funtion
+  '';
+
+  meta = with pkgs.lib; {
+    description = "A bash script for running the doas command with keeping environment variables";
+    homepage = "https://github.com/stas-badzi/doas-keepenv";
+    mainProgram = "doas-keepenv";
+    license = pkgs.lib.licenses.mit;
+    maintainers = with pkgs.lib.maintainers; [ stasbadzi ];
+    platforms = pkgs.lib.platforms.linux;
+  };
+}
