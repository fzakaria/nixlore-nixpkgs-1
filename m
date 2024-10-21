From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flashlabel-yxwl: init at 1.2.1
Date: Mon, 21 Oct 2024 23:58:34 +0000
Message-ID: <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
In-Reply-To: <350375@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375/commits/899c84efdbe5ab62caff4c13bbe6c3a44734a729
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expected supported models according to the download page:

    - A80
    - A80H
    - C80
    - C80H
    - C80S
    - C80Y
    - D80
    - D80 Pro
    - Y8
    - Y8 Pro

Actual supported models according to included drivers:

    - A80
    - A80H
    - A81
    - A81H
    - C80
    - C80H
    - D80
    - D80 Pro
    - Y8
    - Y8 Pro
    - Y80
---
 pkgs/by-name/fl/flashlabel-yxwl/package.nix | 87 +++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/fl/flashlabel-yxwl/package.nix

diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
new file mode 100644
index 000000000000..b862bfd7cb38
--- /dev/null
+++ b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
@@ -0,0 +1,87 @@
+{
+  autoPatchelfHook,
+  cups,
+  lib,
+  requireFile,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flashlabel-yxwl";
+  version = "1.2.1";
+
+  # The source URL currently redirects through “pCloud”, a file storage service
+  # that resists direct downloads.
+  src = requireFile {
+    name = "A4_Linux_Driver_Ver${version}.run";
+    url = "https://flashlabel.net/YXWL-A4driver-linux";
+    hash = "sha256-qkc3NJ1dK0nJf+Q7xL7f1/+X0COWSWMEbH4luzaFARc=";
+  };
+
+  # The driver is distributed as a self-extracting executable consisting of a
+  # shell script concatenated with a gzipped tar archive. The script hard codes
+  # its length in the `lines` variable, which we read to locate the archive.
+  unpackPhase = ''
+    lines="$(sed 's/^lines=//; t; d' "$src")"
+    tail --lines "+$lines" "$src" | tar --extract --gzip --strip-components=1
+  '';
+
+  patchPhase = ''
+    runHook prePatch
+
+    # Remove model from manufacturer name
+    sed --in-place 's/\(^\*Manufacturer: "YXWL\) [^"]*\("$\)/\1\2/' *.ppd
+
+    runHook postPatch
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ cups ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/lib/cups/filter
+    mv {A80,A80H} $out/lib/cups/filter
+
+    mkdir --parents $out/share/cups/model
+    mv *.ppd $out/share/cups/model
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    gzip --best $out/share/cups/model/*.ppd
+  '';
+
+  meta = {
+    description = "CUPS driver for FlashLabel A4 thermal printers";
+    longDescription = ''
+      Supported models:
+
+        - A80
+        - A80H
+        - A81
+        - A81H
+        - C80
+        - C80H
+        - D80
+        - D80 Pro
+        - Y8
+        - Y8 Pro
+        - Y80
+    '';
+    homepage = "https://help.flashlabel.com/support/solutions/articles/150000191214";
+    downloadPage = "https://flashlabel.net/YXWL-A4driver-linux";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      altsalt
+      AndrewKvalheim
+    ];
+  };
+}
