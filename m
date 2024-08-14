From: "Wolf Mermelstein" <wolfmermelstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reSnap: init at v2.5.2
Date: Wed, 14 Aug 2024 19:30:07 +0000
Message-ID: <334700.patch.7c3600a611a5@nixpkgs.nixlore.dev>
In-Reply-To: <334700@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700/commits/7c3600a611a5c55e5bed92bf71f19a097f9600fe
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resnap/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/re/resnap/package.nix

diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
new file mode 100644
index 000000000000..9664856a30bc
--- /dev/null
+++ b/pkgs/by-name/re/resnap/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  ffmpeg,
+  feh,
+  imagemagick_light,
+  lz4,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "resnap";
+  version = "2.5.2";
+
+  src = fetchFromGitHub {
+    owner = "cloudsftp";
+    repo = "resnap";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-thVyf1gTDPLQVtZKoWL7SGiWI++ICWqmF/Ar57I3WP8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  runtimeInputs = [
+    ffmpeg
+    feh
+    imagemagick_light
+    lz4
+  ];
+
+  postFixup = ''
+    substituteInPlace $out/bin/reSnap \
+      --replace-fail "\$0" reSnap
+
+    wrapProgram $out/bin/reSnap \
+      --suffix PATH : "${lib.makeBinPath finalAttrs.runtimeInputs}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D reSnap.sh $out/bin/reSnap
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Take screnshots of your reMarkable tablet over SSH";
+    homepage = "https://github.com/cloudsftp/reSnap";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ _404wolf ];
+    mainProgram = "reSnap";
+  };
+})
