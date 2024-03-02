From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellwerksim-launcher: init at 1.0.0
Date: Sat, 02 Mar 2024 20:20:48 +0000
Message-ID: <292862.patch.a966aeeadffc@nixpkgs.nixlore.dev>
In-Reply-To: <292862@nixpkgs.nixlore.dev>
References: <292862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292862/commits/a966aeeadffc1778c41b22571a04bc6fd297305e
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stellwerksim-launcher/package.nix      | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/st/stellwerksim-launcher/package.nix

diff --git a/pkgs/by-name/st/stellwerksim-launcher/package.nix b/pkgs/by-name/st/stellwerksim-launcher/package.nix
new file mode 100644
index 000000000000..3ed0799dac6c
--- /dev/null
+++ b/pkgs/by-name/st/stellwerksim-launcher/package.nix
@@ -0,0 +1,44 @@
+{ lib, fetchFromGitHub, rustPlatform, adoptopenjdk-icedtea-web, makeWrapper, makeDesktopItem, copyDesktopItems }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "stellwerksim-launcher";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cutestnekoaqua";
+    repo = pname;
+    rev = version;
+    hash = "sha256-cCW0XimsQLlzHOJMTwQN8+grdelihcr/kblOtKp1L8c=";
+  };
+
+  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "Stellwerk Simulator Launcher";
+      exec = pname;
+      icon = pname;
+      comment = meta.description;
+      desktopName = name;
+      genericName = name;
+      terminal = true;
+      categories = [ "Game" ];
+    })
+  ];
+
+  cargoHash = "sha256-+JIHv5ZoSKFzWE7WOBEZwuX8t1x567tRonHw2ZaQN2I=";
+
+  postFixup = ''
+    wrapProgram $out/bin/stellwerksim-launcher --set PATH ${lib.makeBinPath [
+      # Hard requirements
+      adoptopenjdk-icedtea-web
+      ]}
+  '';
+
+  meta = with lib; {
+    description = "A Launcher for the java online game Stellwerk Simulator";
+    homepage = "https://github.com/cutestnekoaqua/stellwerksim-launcher";
+    license = licenses.mit;
+    maintainers = [ maintainers.aprl ];
+  };
+}
