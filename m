From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtfm: drop
Date: Tue, 24 Dec 2024 20:30:07 +0000
Message-ID: <367995.patch.c67ac15eb261@nixpkgs.nixlore.dev>
In-Reply-To: <367995@nixpkgs.nixlore.dev>
References: <367995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367995/commits/c67ac15eb26143413e6ddfecf5eb73970aa1d771
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rt/rtfm/enable-write-permissions.patch    | 10 --
 pkgs/by-name/rt/rtfm/make.patch               | 39 --------
 pkgs/by-name/rt/rtfm/package.nix              | 94 -------------------
 pkgs/by-name/rt/rtfm/shards.nix               | 42 ---------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 1 insertion(+), 185 deletions(-)
 delete mode 100644 pkgs/by-name/rt/rtfm/enable-write-permissions.patch
 delete mode 100644 pkgs/by-name/rt/rtfm/make.patch
 delete mode 100644 pkgs/by-name/rt/rtfm/package.nix
 delete mode 100644 pkgs/by-name/rt/rtfm/shards.nix

diff --git a/pkgs/by-name/rt/rtfm/enable-write-permissions.patch b/pkgs/by-name/rt/rtfm/enable-write-permissions.patch
deleted file mode 100644
index 8023d647f782..000000000000
--- a/pkgs/by-name/rt/rtfm/enable-write-permissions.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/doc2dash/docset_builder.cr	2024-04-20 10:45:32.000673168 +0300
-+++ b/src/doc2dash/docset_builder.cr	2024-04-20 10:45:56.072895349 +0300
-@@ -44,6 +44,7 @@
-       real_dest = @html_dest.join(dest || source)
-       Dir.mkdir_p(Path.new(real_dest).dirname)
-       File.copy(original, real_dest)
-+      File.chmod(real_dest, 0o600)
-       dest || source
-     end
- 
diff --git a/pkgs/by-name/rt/rtfm/make.patch b/pkgs/by-name/rt/rtfm/make.patch
deleted file mode 100644
index 40f327193deb..000000000000
--- a/pkgs/by-name/rt/rtfm/make.patch
+++ /dev/null
@@ -1,39 +0,0 @@
---- a/Makefile	2024-04-20 10:28:36.697545022 +0300
-+++ b/Makefile	2024-04-20 10:37:55.591657540 +0300
-@@ -7,8 +7,10 @@
- 	shards build --debug -Dpreview_mt
- 
- configure:
--	shards install
--	./bin/gi-crystal
-+	mkdir bin/
-+	cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
-+	cd ../..
-+	cp lib/gi-crystal/bin/gi-crystal bin/ && ./bin/gi-crystal
- 
- rtfm:
- 	shards build --release -Dpreview_mt rtfm
-@@ -16,10 +18,10 @@
- docsets: crystal-docset gtk-docset
- 
- crystal-docset:
--	crystal run src/doc2dash/create_crystal_docset.cr
-+	crystal src/doc2dash/create_crystal_docset.cr "@crystal@/share/doc/crystal/api"
- 
- gtk-docset:
--	crystal run src/doc2dash/create_gtk_docset.cr
-+	crystal src/doc2dash/create_gtk_docset.cr "gtk-doc/"
- 
- test: crystal-docset gtk-docset
- 	crystal spec
-@@ -28,8 +30,10 @@
- 	install -D -m 0755 bin/rtfm $(DESTDIR)$(PREFIX)/bin/rtfm
- 	install -D -m 0644 data/io.github.hugopl.rtfm.desktop $(DESTDIR)$(PREFIX)/share/applications/io.github.hugopl.rtfm.desktop
- 	install -D -m 0644 data/icons/hicolor/scalable/apps/io.github.hugopl.rtfm.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/io.github.hugopl.rtfm.svg
-+	gtk4-update-icon-cache --ignore-theme-index $(PREFIX)/share/icons/hicolor
- 	# Settings schema
- 	install -D -m644 data/io.github.hugopl.rtfm.gschema.xml $(DESTDIR)$(PREFIX)/share/glib-2.0/schemas/io.github.hugopl.rtfm.gschema.xml
-+	glib-compile-schemas $(DESTDIR)$(PREFIX)/share/glib-2.0/schemas
- 	# docsets
- 	mkdir -p $(DESTDIR)$(PREFIX)/share/rtfm/docsets/
- 	cp -r data/Crystal.docset $(DESTDIR)$(PREFIX)/share/rtfm/docsets/
diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
deleted file mode 100644
index 3bf066ff18f0..000000000000
--- a/pkgs/by-name/rt/rtfm/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  crystal,
-  wrapGAppsHook4,
-  gobject-introspection,
-  desktopToDarwinBundle,
-  webkitgtk_6_0,
-  sqlite,
-  libadwaita,
-  gtk4,
-  pango,
-  replaceVars,
-}:
-let
-  gtk4' = gtk4.override { x11Support = true; };
-  pango' = pango.override { withIntrospection = true; };
-in
-crystal.buildCrystalPackage rec {
-  pname = "rtfm";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "hugopl";
-    repo = "rtfm";
-    rev = "v${version}";
-    name = "rtfm";
-    hash = "sha256-+s7KXl3+j/BaneOBqVAMJJhmrG6xtcGaHhYnMvUfiVA=";
-  };
-
-  patches = [
-    # 1) fixed gi-crystal binding generator command
-    # 2) fixed docset generator command
-    # 3) added commands to build gschemas and update icon-cache
-    (replaceVars ./make.patch {
-      inherit crystal;
-    })
-    # added chmod +w for copied docs to prevent error:
-    # `Error opening file with mode 'wb': '.../style.css': Permission denied`
-    ./enable-write-permissions.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/doc2dash/create_gtk_docset.cr \
-      --replace-fail 'basedir = Path.new("/usr/share/doc")' 'basedir = Path.new(ARGV[0]? || "gtk-docs")'
-  '';
-
-  shardsFile = ./shards.nix;
-  copyShardDeps = true;
-
-  nativeBuildInputs = [
-    wrapGAppsHook4
-    gobject-introspection
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  buildInputs = [
-    webkitgtk_6_0
-    sqlite
-    libadwaita
-    gtk4'
-    pango'
-  ];
-
-  buildTargets = [
-    "configure"
-    "rtfm"
-    "docsets"
-  ];
-
-  preBuild = ''
-    mkdir gtk-doc/
-
-    for file in "${gtk4'.devdoc}"/share/doc/*; do
-      ln -s "$file" "gtk-doc/$(basename "$file")"
-    done
-
-    for file in "${pango'.devdoc}"/share/doc/*; do
-      ln -s "$file" "gtk-doc/$(basename "$file")"
-    done
-
-    for file in "${libadwaita.devdoc}"/share/doc/*; do
-      ln -s "$file" "gtk-doc/$(basename "$file")"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Dash/docset reader with built in documentation for Crystal and GTK APIs";
-    homepage = "https://github.com/hugopl/rtfm/";
-    license = licenses.mit;
-    mainProgram = "rtfm";
-    maintainers = with maintainers; [ sund3RRR ];
-  };
-}
diff --git a/pkgs/by-name/rt/rtfm/shards.nix b/pkgs/by-name/rt/rtfm/shards.nix
deleted file mode 100644
index 79a2eeb2f0db..000000000000
--- a/pkgs/by-name/rt/rtfm/shards.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  db = {
-    url = "https://github.com/crystal-lang/crystal-db.git";
-    rev = "v0.12.0";
-    sha256 = "1in8w2dz7nlhqgc9l6b3pi6f944m29nhbg3p5j40qzvsrr8lqaj7";
-  };
-  fzy = {
-    url = "https://github.com/hugopl/fzy.git";
-    rev = "6c2395bcdea1889969d0d08c16163c276fe4e473";
-    sha256 = "0vpradafkwckfsq7wqrgkpsli7bfmgc27d38q06l1jzq0z0j92rw";
-  };
-  gi-crystal = {
-    url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.22.2";
-    sha256 = "0bpa1f8iaf97z2kbgjc7nc8km7nd7bppiwna319lm2hvm8m5pw15";
-  };
-  gtk4 = {
-    url = "https://github.com/hugopl/gtk4.cr.git";
-    rev = "v0.16.1";
-    sha256 = "1cqkbh072y70l8g0p040vf50k920p32ry1larnwn9mqabd74jwaj";
-  };
-  harfbuzz = {
-    url = "https://github.com/hugopl/harfbuzz.cr.git";
-    rev = "v0.2.0";
-    sha256 = "06wgqxwyib5416yp53j2iwcbr3bl4jjxb1flm7z103l365par694";
-  };
-  libadwaita = {
-    url = "https://github.com/geopjr/libadwaita.cr.git";
-    rev = "cffabb56e911d2a90c53c2fd14d6bd08bf5ac446";
-    sha256 = "0gcq04vgxg0vff9fcalgzq9phq0y76diihkzhlfn91bdxwkx7rl3";
-  };
-  pango = {
-    url = "https://github.com/hugopl/pango.cr.git";
-    rev = "v0.3.1";
-    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
-  };
-  sqlite3 = {
-    url = "https://github.com/crystal-lang/crystal-sqlite3.git";
-    rev = "v0.20.0";
-    sha256 = "0mqy6rc26i0sf2fdllbbzdhbd1d35npmpqqjz0b1n1vrzrm6fg05";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 05c5d2924793..8824fb2233aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1147,6 +1147,7 @@ mapAliases {
   rockbox_utility = rockbox-utility; # Added 2022-03-17
   rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
   rr-unstable = rr; # Added 2022-09-17
+  rtfm = throw "'rtfm' has been replaced by 'biblioteca'"; # Added 2024-12-27
   rtx = mise; # Added 2024-01-05
   runCommandNoCC = runCommand;
   runCommandNoCCLocal = runCommandLocal;
