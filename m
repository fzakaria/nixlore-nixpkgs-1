From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsequent-sparkling: init at 0-unstable-2024-03-07
Date: Thu, 14 Mar 2024 01:16:46 +0000
Message-ID: <295758.patch.4da023fe6ae0@nixpkgs.nixlore.dev>
In-Reply-To: <295758@nixpkgs.nixlore.dev>
References: <295758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295758/commits/4da023fe6ae035bec0ec02b2e5c13ecbeb99fb15
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/subsequent-sparkling/package.nix       | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/su/subsequent-sparkling/package.nix

diff --git a/pkgs/by-name/su/subsequent-sparkling/package.nix b/pkgs/by-name/su/subsequent-sparkling/package.nix
new file mode 100644
index 000000000000..89e7cc21ad8d
--- /dev/null
+++ b/pkgs/by-name/su/subsequent-sparkling/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenvNoCC, fetchzip, fetchurl }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "subsequent-sparkling";
+  version = "0-unstable-2024-03-07";
+
+  src = fetchzip {
+    url = "https://drive.google.com/uc?export=download&id=1t1ljGAQQjllcjKDCD3MyqOiL7_3mH3cS";
+    hash = "sha256-b9MA+XjNfKYWNG/s+KXIk4Yp9maqfZ7RS0ZltSGFKDo=";
+    stripRoot = false;
+    extension = "zip";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 *.otf -t $out/share/fonts/opentype/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A manga font";
+    homepage = "https://randallfonts.carrd.co/#fonts";
+    license = licenses.ofl;
+    maintainers = [ maintainers.marsam ];
+    platforms = platforms.all;
+  };
+}
