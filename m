From: "sund3RRR" <evenquantity@gamil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plots: drop
Date: Wed, 05 Feb 2025 07:53:37 +0000
Message-ID: <379516.patch.9a4dedf2995a@nixpkgs.nixlore.dev>
In-Reply-To: <379516@nixpkgs.nixlore.dev>
References: <379516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379516/commits/9a4dedf2995afd5bfba6c9271608f2e6e2a57b36
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plots/package.nix | 74 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/pl/plots/package.nix

diff --git a/pkgs/by-name/pl/plots/package.nix b/pkgs/by-name/pl/plots/package.nix
deleted file mode 100644
index 781309d7aa54..000000000000
--- a/pkgs/by-name/pl/plots/package.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  gobject-introspection,
-  libadwaita,
-  wrapGAppsHook4,
-  lmmath,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "plots";
-  version = "0.8.5";
-
-  src = fetchFromGitHub {
-    owner = "alexhuntley";
-    repo = "Plots";
-    rev = "v${version}";
-    hash = "sha256-GjNpaorxkkhZsqrKq4kO5nqF5+4I4tmSc023AZpY8Sw=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook4
-  ];
-  buildInputs = [ libadwaita ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pygobject3
-    numpy
-    lark
-    jinja2
-    freetype-py
-    pyopengl
-    pycairo
-    pyglm
-  ];
-
-  nativeCheckInputs = with python3Packages; [ pytest ];
-
-  postInstall = ''
-    install -D ${lmmath}/share/fonts/opentype/latinmodern-math.otf -t $out/share/fonts/
-
-    install -D res/com.github.alexhuntley.Plots.metainfo.xml -t $out/share/metainfo/
-    install -D res/com.github.alexhuntley.Plots.desktop -t $out/share/applications/
-    install -D res/com.github.alexhuntley.Plots.svg -t $out/share/icons/hicolor/scalable/apps/
-    install -D res/com.github.alexhuntley.Plots-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps/
-
-    for lang_dir in help/*; do
-      lang=$(basename "$lang_dir")
-      install -D -t $out/share/help/$lang/plots/ $lang_dir/*
-    done
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "Graph plotting app for GNOME";
-    mainProgram = "plots";
-    longDescription = ''
-      Plots is a graph plotting app for GNOME.
-      Plots makes it easy to visualise mathematical formulae.
-      In addition to basic arithmetic operations, it supports trigonometric, hyperbolic, exponential and logarithmic functions, as well as arbitrary sums and products.
-      It can display polar equations, and both implicit and explicit Cartesian equations.
-    '';
-    homepage = "https://github.com/alexhuntley/Plots";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sund3RRR ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6157b05df0af..c22f87901aa5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1097,6 +1097,7 @@ mapAliases {
   pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
   pipewire-media-session = throw "pipewire-media-session is no longer maintained and has been removed. Please use Wireplumber instead.";
   pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
+  plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
   pltScheme = racket; # just to be sure
   poac = cabinpkg; # Added 2025-01-22
   poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
