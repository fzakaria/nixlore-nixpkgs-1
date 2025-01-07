From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dinish: init at 4.005
Date: Tue, 07 Jan 2025 16:12:15 +0000
Message-ID: <371842.patch.0cf0f7ca9fa7@nixpkgs.nixlore.dev>
In-Reply-To: <371842@nixpkgs.nixlore.dev>
References: <371842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371842/commits/0cf0f7ca9fa726a4fef2a39c18951af8d6edd433
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinish/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/di/dinish/package.nix

diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
new file mode 100644
index 000000000000..7e316fc56e1a
--- /dev/null
+++ b/pkgs/by-name/di/dinish/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "dinish";
+  version = "4.005";
+
+  src = fetchzip {
+    url = "https://github.com/playbeing/dinish/releases/download/v${version}/dinish-ttf.zip";
+    stripRoot = false;
+    hash = "sha256-K4JzqzlxOpy4rIF9kdrQlCIyrykDhnF1p1Q8CDMWBqg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/playbeing/dinish";
+    changelog = "https://github.com/playbeing/dinish/blob/v${version}/FONTLOG.txt";
+    description = "Modern computer font inspired by DIN 1451";
+    longDescription = "DINish is one of many modern computer fonts that were inspired by the lettering of the German Autobahn road signs. It is professionally designed, and usable for body text and captions, even spreadsheets. Its unadorned style is easy to read, and although it is close to a century old maintains a fresh look.";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ vji ];
+  };
+}
