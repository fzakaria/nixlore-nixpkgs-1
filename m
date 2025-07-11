From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] navidromePlugins.apple-music: init at 0.2.0
Date: Fri, 11 Jul 2025 23:56:18 +0000
Message-ID: <424464.patch.072d267c95e9@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464/commits/072d267c95e9ba6d51ff648867c7dcb40ae7f9a8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../navidrome/plugins/apple-music/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/apple-music/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
new file mode 100644
index 000000000000..0796270459da
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  pkgs,
+  buildNavidromePlugin,
+}:
+
+buildNavidromePlugin rec {
+  pname = "apple-music-plugin";
+  version = "0.2.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "navidrome";
+    repo = "apple-music-plugin";
+    tag = "v${version}";
+    hash = "sha256-45nUrIDXCtkh08TeZoc6j2BcGLQnpVJu23L56nIBN1s=";
+  };
+
+  vendorHash = "sha256-G1B6W8ZKoLuNwvOt3z5vSKcQmF2574j41A0lC+u39uI=";
+
+  meta = {
+    description = "Fetches artist metadata from Apple Music using free iTunes/Apple Music endpoints";
+    homepage = "https://github.com/navidrome/apple-music-plugin";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
