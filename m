From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wine-discord-ipc-bridge: init at unstable-2023-08-09
Date: Fri, 24 May 2024 14:30:26 +0000
Message-ID: <314298.patch.22beb958eff3@nixpkgs.nixlore.dev>
In-Reply-To: <314298@nixpkgs.nixlore.dev>
References: <314298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314298/commits/22beb958eff30548cfaa3240409f20b44871c720
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wi/wine-discord-ipc-bridge/package.nix    | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix

diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
new file mode 100644
index 000000000000..bd873bd7ba33
--- /dev/null
+++ b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "wine-discord-ipc-bridge";
+  version = "unstable-2023-08-09";
+
+  src = fetchFromGitHub {
+    owner = "0e4ef622";
+    repo = "wine-discord-ipc-bridge";
+    rev = "f8198c9d52e708143301017a296f7557c4387127";
+    hash = "sha256-tAknITFlG63+gI5cN9SfUIUZkbIq/MgOPoGIcvoNo4Q=";
+  };
+
+  postPatch = ''
+    patchShebangs winediscordipcbridge-steam.sh
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp winediscordipcbridge.exe $out/bin
+    cp winediscordipcbridge-steam.sh $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Enable games running under wine to use Discord Rich Presence";
+    homepage = "https://github.com/0e4ef622/wine-discord-ipc-bridge";
+    license = licenses.mit;
+    maintainers = [ maintainers.uku3lig ];
+    mainProgram = "winediscordipcbridge";
+    platforms = [ "mingw32" ];
+  };
+}
