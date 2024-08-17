From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] reco: init at 5.0.2
Date: Sat, 17 Aug 2024 07:41:04 +0000
Message-ID: <335307.patch.19524b4d3586@nixpkgs.nixlore.dev>
In-Reply-To: <335307@nixpkgs.nixlore.dev>
References: <335307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335307/commits/19524b4d3586ab6600463a92a1f5bfbe65e70e50
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reco/package.nix | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/re/reco/package.nix

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
new file mode 100644
index 000000000000..27742087dc43
--- /dev/null
+++ b/pkgs/by-name/re/reco/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wrapGAppsHook4,
+  libgee,
+  live-chart,
+  ryokucha,
+  pantheon,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reco";
+  version = "5.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ryonakano";
+    repo = "reco";
+    rev = finalAttrs.version;
+    hash = "sha256-uZAcZJLQH0MTI4NSJnZvzYPBFVXGBqAhsjVLAVP/ZwI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libgee
+    live-chart
+    ryokucha
+    pantheon.granite7
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-libav
+  ];
+
+  mesonFlags = [ (lib.mesonBool "use_submodule" false) ];
+
+  meta = {
+    description = "Audio recorder focused on being concise and simple to use";
+    homepage = "https://github.com/ryonakano/reco";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "com.github.ryonakano.reco";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
