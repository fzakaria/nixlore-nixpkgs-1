From: "Richard J. Acton" <richardjacton@richardjacton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Sun, 13 Jul 2025 11:57:18 +0000
Message-ID: <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
In-Reply-To: <424810@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810/commits/e1d28ae48680298adaf1b58f97c5453623218ec8
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/ia-writer-mono/package.nix | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ia/ia-writer-mono/package.nix

diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
new file mode 100644
index 000000000000..0239d3170c0c
--- /dev/null
+++ b/pkgs/by-name/ia/ia-writer-mono/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "ia-writer-mono";
+  version = "0-unstable-2023-06-16";
+
+  src = fetchFromGitHub {
+    owner = "iaolo";
+    repo = "iA-Fonts";
+    rev = "f32c04c3058a75d7ce28919ce70fe8800817491b";
+    hash = "sha256-2T165nFfCzO65/PIHauJA//S+zug5nUwPcg8NUEydfc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp iA\ Writer\ Mono/Variable/*.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "iA Writer Mono Typeface";
+    homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.richardjacton ];
+  };
+}
