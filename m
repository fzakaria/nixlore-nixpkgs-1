From: "heyimnova" <git@heyimnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-screenaudio: init at 1.9.2
Date: Fri, 17 Nov 2023 10:59:56 +0000
Message-ID: <268088.patch.105686252018@nixpkgs.nixlore.dev>
In-Reply-To: <268088@nixpkgs.nixlore.dev>
References: <268088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268088/commits/10568625201892d74cd4237603acea9df75f09f5
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../discord-screenaudio/default.nix           | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
new file mode 100644
index 000000000000..e0b915536cdd
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
@@ -0,0 +1,71 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, makeShellWrapper
+, wrapQtAppsHook
+, cmake
+, qtbase
+, qtwebengine
+, knotifications
+, kxmlgui
+, kglobalaccel
+, pipewire
+, bash
+, xdg-desktop-portal
+}:
+
+stdenv.mkDerivation rec {
+  pname = "discord-screenaudio";
+  version = "1.9.2";
+
+  src = fetchFromGitHub {
+    owner = "maltejur";
+    repo = "discord-screenaudio";
+    rev = "v${version}";
+    sha256 = "sha256-it7JSmiDz3k1j+qEZrrNhyAuoixiQuiEbXac7lbJmko=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    wrapQtAppsHook
+    cmake
+    qtbase
+    qtwebengine
+    knotifications
+    kxmlgui
+  ];
+
+  buildInputs = [
+    kglobalaccel
+    pipewire
+    bash
+    xdg-desktop-portal
+  ];
+
+  cmakeFlags = [
+    "-DPipeWire_INCLUDE_DIRS=${pipewire.dev}/include/pipewire-0.3"
+    "-DSpa_INCLUDE_DIRS=${pipewire.dev}/include/spa-0.2"
+  ];
+
+  dontWrapQtApps = true;
+
+  # Make sure kglobalaccel is running for keybinds to work
+  postFixup = ''
+    wrapProgramShell $out/bin/discord-screenaudio \
+      ''${qtWrapperArgs[@]} \
+      --run "${kglobalaccel}/bin/kglobalaccel5 &"
+  '';
+
+  meta = with lib; {
+    description = "Discord client that supports streaming with audio on Linux";
+    longDescription = "Requires Pipewire, it currently doesn't work with PulseAudio. It can only share primary screen on X11.";
+    homepage = "https://github.com/maltejur/discord-screenaudio";
+    changelog = "https://github.com/maltejur/discord-screenaudio/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ heyimnova ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    sourceProvenance = [ sourceTypes.fromSource ];
+    mainProgram = "discord-screenaudio";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e389fb3d9338..f4e60f8ae53b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41605,6 +41605,8 @@ with pkgs;
 
   discordo = callPackage ../applications/networking/discordo/default.nix { };
 
+  discord-screenaudio = libsForQt5.callPackage ../applications/networking/instant-messengers/discord-screenaudio { };
+
   golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah { };
 
   golden-cheetah-bin = callPackage ../applications/misc/golden-cheetah-bin {};
