From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] dinish: init at 4.005
Date: Thu, 30 Jan 2025 22:44:54 +0000
Message-ID: <378144.patch.9616d76900ee@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/9616d76900ee736fc41f85ea8e2752dd898404ba
X-GitHub-Login: coat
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
