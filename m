From: "Dovydas Kersys" <dovydas@kersys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine: init at 2.60.1
Date: Sat, 24 Aug 2024 18:47:00 +0000
Message-ID: <337063.patch.3955f11cbc5f@nixpkgs.nixlore.dev>
In-Reply-To: <337063@nixpkgs.nixlore.dev>
References: <337063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337063/commits/3955f11cbc5f3b46d67b93ad0315091b57b5f0f5
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/caprine/default.nix    | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/caprine/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/caprine/default.nix b/pkgs/applications/networking/instant-messengers/caprine/default.nix
new file mode 100644
index 000000000000..6fc2e4099964
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/caprine/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, electron
+, buildNpmPackage
+, makeDesktopItem
+, copyDesktopItems
+}:
+
+buildNpmPackage rec {
+	pname = "Caprine";
+	version = "2.60.1";
+	src = fetchFromGitHub {
+		owner = "sindresorhus";
+		repo = "caprine";
+		rev = "v${version}";
+		sha256 = "sha256-y4W295i7FhgJC3SlwSr801fLOGJY1WF136bbkkBUvyw=";
+	};
+	
+	npmDepsHash = "sha256-JHaUc2p+wHsqWtls8xquHK9qnypuCrR0AQMGxcrTsC0=";	
+
+	ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+	nativeBuildInputs = [ copyDesktopItems ];
+
+	postBuild = ''
+		npm exec electron-builder -- \
+		--dir \
+		--linux \
+		-c.electronDist=${electron}/libexec/electron \
+		-c.electronVersion=${electron.version}
+	'';
+
+	installPhase = ''
+		runHook preInstall
+
+		mkdir -p $out/share/lib/caprine $out/bin		
+		cp -r dist/linux*-unpacked/{locales,resources{,.pak}} $out/share/lib/caprine
+		makeWrapper '${electron}/bin/electron' "$out/bin/caprine" \
+			--add-flags $out/share/lib/caprine/resources/app.asar \
+			--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+			--inherit-argv0
+		
+		for s in 16 32 48 64 128 256 512; do
+			size=${"$"}{s}x$s
+			install -Dm644 $src/build/icons/$size.png $out/share/icons/hicolor/$size/apps/caprine.png
+		done
+
+		runHook postInstall
+	'';
+
+	desktopItems = [
+		(makeDesktopItem {
+		name = "caprine";
+		exec = "caprine %U";
+		icon = "caprine";
+		desktopName = "Caprine";
+		comment = meta.description;
+		categories = [ "Network" "Chat" ];
+		startupWMClass = "Caprine";
+		})
+	];
+
+
+	meta = with lib; {
+		description = "An elegant Facebook Messenger desktop app";
+		homepage = "https://sindresorhus.com/caprine";
+		license = licenses.mit;
+		maintainers = with maintainers; [ dxwil ];
+		inherit (electron.meta) platforms;
+		mainProgram = "caprine";
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff352964cc01..23cf135b9bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29199,6 +29199,8 @@ with pkgs;
 
   canto-daemon = callPackage ../applications/networking/feedreaders/canto-daemon { };
 
+  caprine = callPackage ../applications/networking/instant-messengers/caprine { };
+
   caprine-bin = callPackage ../applications/networking/instant-messengers/caprine-bin { };
 
   carddav-util = callPackage ../tools/networking/carddav-util { };
