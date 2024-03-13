From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aleo-fonts: init at 2.0.0-unstable-2023-06-03
Date: Wed, 13 Mar 2024 10:25:28 +0000
Message-ID: <295576.patch.c99c3597e16b@nixpkgs.nixlore.dev>
In-Reply-To: <295576@nixpkgs.nixlore.dev>
References: <295576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295576/commits/c99c3597e16b658c540a54e0eafbaa7bb4ca9ac4
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aleo-fonts/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/al/aleo-fonts/package.nix

diff --git a/pkgs/by-name/al/aleo-fonts/package.nix b/pkgs/by-name/al/aleo-fonts/package.nix
new file mode 100644
index 000000000000..0bcb4294fab2
--- /dev/null
+++ b/pkgs/by-name/al/aleo-fonts/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "aleo-fonts";
+  version = "2.0.0-unstable-2023-06-03";
+
+  src = fetchFromGitHub {
+    owner = "AlessioLaiso";
+    repo = "aleo";
+    rev = "ce875e48d9983031648e87f38b7a269f4fbf5eb5";
+    hash = "sha256-HSxP5/sLHQTujBVt1u93625EXEc42lxpt8W1//6ngWM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 fonts/variable/*.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Slab serif typeface designed by Alessio Laiso";
+    homepage = "https://github.com/AlessioLaiso/aleo";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    platforms = lib.platforms.all;
+  };
+}
