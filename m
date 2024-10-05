From: "kmogged" <22965352+kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buckets: init at 0.75.0 Adds initial package for the financial application buckets (https://www.budgetwithbuckets.com/)
Date: Sat, 05 Oct 2024 01:57:44 +0000
Message-ID: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
In-Reply-To: <346573@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573/commits/5d6219c83cedec5868aabbd11f914e2b28197881
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buckets/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/bu/buckets/package.nix

diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
new file mode 100644
index 000000000000..4a572cf0d0cf
--- /dev/null
+++ b/pkgs/by-name/bu/buckets/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchurl,
+  appimageTools,
+  lib,
+  makeWrapper,
+  stdenv,
+}:
+
+let
+
+  inherit (stdenv.hostPlatform) system;
+
+  platform =
+    {
+      x86_64-linux = "amd64";
+      aarch64-linux = "arm64";
+    }
+    .${system};
+
+  # Get hash in sri format
+  # nix-prefetch-url <url> | xargs nix hash to-sri --type sha256 --extra-experimental-features nix-command
+  hash =
+    {
+      x86_64-linux = "sha256-Gj/VDsV+ks8bhsFwU47+oBmsYOa0lQMHZeqQ3/IHm9E=";
+      aarch64-linux = "sha256-9pIT7iiarHBtHRdX5lqdfmJLJLMkugqZdprBZm5g1A8=";
+    }
+    .${system};
+
+  pname = "buckets";
+  version = "0.75.0";
+  src = fetchurl {
+    url = "https://github.com/buckets/application/releases/download/v${version}/Buckets-linux-latest-${platform}-${version}.AppImage";
+    inherit hash;
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];
+  extraInstallCommands = ''
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram $out/bin/buckets
+    install -m 444 -D ${appimageContents}/buckets.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/buckets.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=buckets'
+    for size in 16 32 48 64 128 256 512; do
+        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${size}x''${size}/apps/buckets.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/buckets.png
+    done
+  '';
+
+  meta = {
+    description = "Private family budgeting app";
+    homepage = "https://www.budgetwithbuckets.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ kmogged ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "buckets";
+  };
+}
