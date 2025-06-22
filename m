From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jetbrains: fix Darwin wrapper script
Date: Sun, 22 Jun 2025 15:48:14 +0000
Message-ID: <419026.patch.498f52548c87@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026/commits/498f52548c8701fca527f52cbbca201b1d001a39
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/darwin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/darwin.nix b/pkgs/applications/editors/jetbrains/bin/darwin.nix
index fa73088e7287..a698d9ab205a 100644
--- a/pkgs/applications/editors/jetbrains/bin/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/bin/darwin.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation {
     cp -Tr *.app "$APP_DIR"
     mkdir -p "$out/bin"
     cat << EOF > "$out/bin/${loname}"
+    #!${stdenvNoCC.shell}
     open -na '$APP_DIR' --args "\$@"
     EOF
     chmod +x "$out/bin/${loname}"
