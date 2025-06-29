From: "Yureka" <gh@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_Revert_"speakersafetyd:_1.0.2_=E2=86=92_1.1.2;_refa?= =?utf-8?q?ctor_package;_add_myself_as_maintainer"?=
Date: Sun, 29 Jun 2025 11:32:05 +0000
Message-ID: <420961.patch.ea4be6b91623@nixpkgs.nixlore.dev>
In-Reply-To: <420961@nixpkgs.nixlore.dev>
References: <420961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420961/commits/ea4be6b91623330b86f83c848d6cda03fb0f6f02
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakersafetyd/package.nix    | 63 +++++++------------
 .../speakersafetyd/remove-install-paths.patch | 16 -----
 2 files changed, 24 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/sp/speakersafetyd/remove-install-paths.patch

diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index ec73d4cbd676..51f02ac93fa1 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -2,29 +2,23 @@
   stdenv,
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchCrate,
   pkg-config,
   alsa-lib,
+  rust,
   udevCheckHook,
-  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage rec {
   pname = "speakersafetyd";
-  version = "1.1.2";
+  version = "1.0.2";
 
-  src = fetchFromGitHub {
-    owner = "AsahiLinux";
-    repo = "speakersafetyd";
-    tag = finalAttrs.version;
-    hash = "sha256-sSGoF2c5HfPM2FBrBJwJ9NvExYijGx6JH1bJp3epfe0=";
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-3DzBNebg1y/+psD2zOpDsnRJmabQLeO1UMxPq9M0CsU=";
   };
-
-  cargoHash = "sha256-9XbrIY1VwnHtqi/ZfS952SyjNjA/TJRdOqCsPReZI8o=";
-
-  patches = [
-    ./remove-install-paths.patch
-  ];
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DnOnqi60JsRX8yqEM/5zZ3yX/rk85/ruwL3aW1FRXKg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -33,41 +27,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ alsa-lib ];
 
   postPatch = ''
-    substituteInPlace speakersafetyd.service \
-      --replace-fail "/usr" \
-                     "$out"
-
-    substituteInPlace Makefile \
-      --replace-fail "target/release" \
-                     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType" \
+    substituteInPlace speakersafetyd.service --replace "/usr" "$out"
+    substituteInPlace Makefile --replace "target/release" "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType"
+    # creating files in /var does not make sense in a nix package
+    substituteInPlace Makefile --replace 'install -dDm0755 $(DESTDIR)/$(VARDIR)/lib/speakersafetyd/blackbox' ""
   '';
 
   installFlags = [
-    "DESTDIR=$(out)"
-    "BINDIR=bin"
-    "UNITDIR=lib/systemd/system"
-    "UDEVDIR=lib/udev/rules.d"
-    "SHAREDIR=share"
-    "TMPFILESDIR=lib/tmpfiles.d"
+    "BINDIR=$(out)/bin"
+    "UNITDIR=$(out)/lib/systemd/system"
+    "UDEVDIR=$(out)/lib/udev/rules.d"
+    "SHAREDIR=$(out)/share"
+    "TMPFILESDIR=$(out)/lib/tmpfiles.d"
   ];
 
   dontCargoInstall = true;
   doInstallCheck = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Userspace daemon that implements the Smart Amp protection model";
+  meta = with lib; {
+    description = "Userspace daemon written in Rust that implements an analogue of the Texas Instruments Smart Amp speaker protection model";
     mainProgram = "speakersafetyd";
     homepage = "https://github.com/AsahiLinux/speakersafetyd";
-    maintainers = with lib.maintainers; [
-      normalcea
+    maintainers = with maintainers; [
       flokli
       yuka
     ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    license = licenses.mit;
+    platforms = platforms.linux;
   };
-})
+}
diff --git a/pkgs/by-name/sp/speakersafetyd/remove-install-paths.patch b/pkgs/by-name/sp/speakersafetyd/remove-install-paths.patch
deleted file mode 100644
index 9581dc7ca1e5..000000000000
--- a/pkgs/by-name/sp/speakersafetyd/remove-install-paths.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 41bf7b4..ca14be7 100644
---- a/Makefile
-+++ b/Makefile
-@@ -24,11 +24,8 @@ install-data:
- 	install -pm0644 95-speakersafetyd.rules $(DESTDIR)/$(UDEVDIR)/95-speakersafetyd.rules
- 	install -dDm0755 $(DESTDIR)/$(SHAREDIR)/speakersafetyd/apple
- 	install -pm0644 -t $(DESTDIR)/$(SHAREDIR)/speakersafetyd/apple $(wildcard conf/apple/*)
--	install -dDm0755 -o $(SPEAKERSAFETYD_USER) -g $(SPEAKERSAFETYD_GROUP) $(DESTDIR)/$(VARDIR)/lib/speakersafetyd
--	install -dDm0700 -o $(SPEAKERSAFETYD_USER) -g $(SPEAKERSAFETYD_GROUP) $(DESTDIR)/$(VARDIR)/lib/speakersafetyd/blackbox
- 	install -dDm0755 $(DESTDIR)/$(TMPFILESDIR)
- 	install -pm0644 speakersafetyd.tmpfiles $(DESTDIR)/$(TMPFILESDIR)/speakersafetyd.conf
--	install -dDm0755 -o $(SPEAKERSAFETYD_USER) -g $(SPEAKERSAFETYD_GROUP) $(DESTDIR)/run/speakersafetyd
- 
- uninstall:
- 	rm -f $(DESTDIR)/$(BINDIR)/speakersafetyd $(DESTDIR)/$(UNITDIR)/speakersafetyd.service $(DESTDIR)/$(UDEVDIR)/95-speakersafetyd.rules $(DESTDIR)/$(TMPFILESDIR)/speakersafetyd.conf
