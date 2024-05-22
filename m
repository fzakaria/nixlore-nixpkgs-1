From: "TheBlackEntity" <36412486+TheBlackEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gale: init at 0.4.0
Date: Wed, 22 May 2024 15:16:48 +0000
Message-ID: <313706.patch.a1bd6b0b19cc@nixpkgs.nixlore.dev>
In-Reply-To: <313706@nixpkgs.nixlore.dev>
References: <313706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313706/commits/a1bd6b0b19cc04ff204934ac5ba9cf128d3903e9
X-GitHub-Login: Test-Account666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ga/gale/fix_broken_link_handler.patch     | 13 +++
 pkgs/by-name/ga/gale/hardcode_changelog.patch | 97 +++++++++++++++++++
 pkgs/by-name/ga/gale/package.nix              | 84 ++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/ga/gale/fix_broken_link_handler.patch
 create mode 100644 pkgs/by-name/ga/gale/hardcode_changelog.patch
 create mode 100644 pkgs/by-name/ga/gale/package.nix

diff --git a/pkgs/by-name/ga/gale/fix_broken_link_handler.patch b/pkgs/by-name/ga/gale/fix_broken_link_handler.patch
new file mode 100644
index 000000000000..464c52545191
--- /dev/null
+++ b/pkgs/by-name/ga/gale/fix_broken_link_handler.patch
@@ -0,0 +1,13 @@
+diff --git a/src-tauri/src/manager/downloader.rs b/src-tauri/src/manager/downloader.rs
+index 1cbe408..a4d76d8 100644
+--- a/src-tauri/src/manager/downloader.rs
++++ b/src-tauri/src/manager/downloader.rs
+@@ -31,7 +31,7 @@ pub mod updater;
+ pub fn setup(app: &AppHandle) -> Result<()> {
+     app.manage(Mutex::new(InstallState::default()));
+ 
+-    tauri_plugin_deep_link::register("ror2mm", deep_link_handler(app.clone()))?;
++    //tauri_plugin_deep_link::register("ror2mm", deep_link_handler(app.clone()))?;
+ 
+     Ok(())
+ }
diff --git a/pkgs/by-name/ga/gale/hardcode_changelog.patch b/pkgs/by-name/ga/gale/hardcode_changelog.patch
new file mode 100644
index 000000000000..10512a438357
--- /dev/null
+++ b/pkgs/by-name/ga/gale/hardcode_changelog.patch
@@ -0,0 +1,97 @@
+diff --git a/src/routes/+page.svelte b/src/routes/+page.svelte
+index bc5ff71..926e203 100644
+--- a/src/routes/+page.svelte
++++ b/src/routes/+page.svelte
+@@ -23,11 +23,84 @@
+ </div>
+ 
+ <div class="px-6 overflow-y-auto text-slate-100 w-full">
+-	{#await changelogPromise}
+-		Loading changelog...
+-	{:then changelog}
+-		<Markdown source={changelog} />
+-	{:catch error}
+-		Failed to load changelog: {error.message}
+-	{/await}
++	<Markdown source='# Changelog
++
++## 0.4.0 (2024-05-22)
++
++### Added
++
++- Dialog when enabling a mod which has disabled dependencies
++- Dialog before updating all mods
++- More options when importing profiles (similarly to r2modman/Thunderstore Mod Manager)
++- Close button to all dialogs
++- Confirm dialog when aborting mod installation
++- Zoom preference
++
++### Removed
++
++- Quit button
++
++### Changed
++
++- Config parser now allows invalid semver versions
++- Increased interval between fetching mods from Thunderstore
++- Various UI improvements
++
++### Fixed
++
++- Auto updater not working (*not retroactive; you still need to manually update to this version*)
++- Improve performance for dependency trees
++- Improve performance of config parsing
++- Parsing config entries without a value
++- "Update all" banner showing the wrong number of mods
++- Config files being copied from other profiles when importing from code
++- Launching games with doorstop v4
++- Uninstalled mods sometimes not being deleted from the file system
++
++## 0.3.1 (2024-05-15)
++
++### Fixed
++
++- Compatibility with profiles created prior to 0.3.0
++
++## 0.3.0 (2024-05-15)
++
++### Added
++
++- Profile import from file
++- Profile export to file
++- Ability to cancel mod installation
++- Ability to remove mod without its dependencies
++- Mod disabling and enabling
++
++### Changed
++
++- The config parser now supports untagged entries
++- Decimal config sliders now have a step of 0.01 (instead of 1)
++- Various UI improvements
++
++### Fixed
++
++- Importing profiles with disabled mods
++
++## 0.2.0 (2024-05-08)
++
++### Added 
++
++- Proper logo & icons
++
++### Changed
++
++- Gale itself is now hidden in the mod list
++- Config entries are no longer required to be in the acceptable range
++
++### Fixed 
++
++- Crash when opening on Linux (hopefully) (thanks testaccount666 on discord)
++- Screenshots in the Thunderstore README
++
++## 0.1.0 (2024-05-07)
++
++- Initial release
++' />
+ </div>
+\ No newline at end of file
diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
new file mode 100644
index 000000000000..4282fae11340
--- /dev/null
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  openssl,
+  pkg-config,
+  freetype,
+  libsoup,
+  gtk3,
+  webkitgtk,
+  nodejs-slim,
+  cargo-tauri,
+  cargo,
+  rustPlatform,
+  rustc,
+}:
+
+buildNpmPackage rec {
+
+  pname = "gale";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Kesomannen";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-yo/Mcvrt/Kn1Zlz7lbL3n7eyT2L9dJA5PTGgWLuxJ9M=";
+  };
+
+  npmDepsHash = "sha256-z0ax5xCDcEtiBKIyM+zdck4tnyeO9TUSpnlB+d3+0xE=";
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = src + "/src-tauri/Cargo.lock";
+    outputHashes = {
+      "fix-path-env-0.0.0" = "sha256-kSpWO2qMotpsYKJokqUWCUzGGmNOazaREDLjke4/CtE=";
+    };
+  };
+
+  configurePhase = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  preBuild = ''
+    cargo tauri build -b deb
+  '';
+
+  cargoRoot = "src-tauri/";
+
+  preInstall = ''
+    mv src-tauri/target/release/bundle/deb/*/data/usr/ "$out"
+  '';
+
+  prePatch = ''
+    patch -p1 < ${./fix_broken_link_handler.patch}
+    patch -p1 < ${./hardcode_changelog.patch}
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    cargo-tauri
+    nodejs-slim
+    openssl
+  ];
+
+  buildInputs = [
+    openssl
+    freetype
+    libsoup
+    gtk3
+    webkitgtk
+  ];
+
+  meta = {
+    description = "Lightweight mod manager for Thunderstore written in Rust";
+    homepage = "https://github.com/Kesomannen/gale";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ TestAccount666 ];
+    mainProgram = "gale";
+    platforms = [ "x86_64-linux" ];
+  };
+}
