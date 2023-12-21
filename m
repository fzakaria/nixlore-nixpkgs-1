From: "Gereon Schomber" <gereon.schomber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsgain: init at 3.4
Date: Thu, 21 Dec 2023 21:34:25 +0000
Message-ID: <275903.patch.a6128dcdcb9c@nixpkgs.nixlore.dev>
In-Reply-To: <275903@nixpkgs.nixlore.dev>
References: <275903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275903/commits/a6128dcdcb9c70a21241428b945985f575f68a90
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsgain/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsgain/package.nix

diff --git a/pkgs/by-name/rs/rsgain/package.nix b/pkgs/by-name/rs/rsgain/package.nix
new file mode 100644
index 000000000000..68a0cf63bf0e
--- /dev/null
+++ b/pkgs/by-name/rs/rsgain/package.nix
@@ -0,0 +1,35 @@
+{ lib
+  , stdenv
+  , cmake
+  , fetchFromGitHub
+  , libebur128
+  , taglib
+  , ffmpeg
+  , inih
+  , fmt
+  , pkg-config
+  , zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rsgain";
+  version = "3.4";
+
+  src = fetchFromGitHub {
+    owner = "complexlogic";
+    repo = finalAttrs.pname;
+    rev = "v" + finalAttrs.version;
+    hash = "sha256-AiNjsrwTF6emcwXo2TPMbs8mLavGS7NsvytAppMGKfY=";
+  };
+
+  buildInputs = [ ffmpeg inih taglib libebur128 zlib fmt ];
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  meta = with lib; {
+    description = "A ReplayGain 2.0 command line utility";
+    homepage = "https://github.com/complexlogic/rsgain";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = [ maintainers.incrediblelaser ];
+  };
+})
