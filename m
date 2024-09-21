From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sblast: init at 0.7.0
Date: Sat, 21 Sep 2024 08:53:03 +0000
Message-ID: <343460.patch.def6d0caf379@nixpkgs.nixlore.dev>
In-Reply-To: <343460@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460/commits/def6d0caf379f5679f072cf90055c2c0a1d37c5e
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sblast` is a CLI tool to cast your pulseaudio or pipewire system audio to any DLNA renderer, for example, your T.V.
project homepage: <https://github.com/ugjka/sblast>

the audio stream is pulled by the DLNA renderer from the host machine's port 9000, so one must open that in the firewall

```nix
networking.firewall.allowedTCPPorts = [ 9000 ];
```

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/sb/sblast/package.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/sb/sblast/package.nix

diff --git a/pkgs/by-name/sb/sblast/package.nix b/pkgs/by-name/sb/sblast/package.nix
new file mode 100644
index 000000000000..a9caf85253b0
--- /dev/null
+++ b/pkgs/by-name/sb/sblast/package.nix
@@ -0,0 +1,61 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  ffmpeg,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  pulseaudio,
+  testers,
+}:
+let
+  self = buildGoModule rec {
+    pname = "sblast";
+    version = "0.7.0";
+
+    src = fetchFromGitHub {
+      owner = "ugjka";
+      repo = "sblast";
+      rev = "v${version}";
+      hash = "sha256-+ZeZ2lohAngfljCa/z9yjCKvQwCMEiwzzPFrpAU8lWA=";
+    };
+
+    vendorHash = "sha256-yPwLilMiDR1aSeuk8AEmuYPsHPRWqiByGLwgkdI5t+s=";
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+    ];
+
+    postInstall = ''
+      wrapProgram $out/bin/sblast \
+          --suffix PATH : ${
+            lib.makeBinPath [
+              ffmpeg
+              pulseaudio
+            ]
+          }
+    '';
+
+    # build only the toplevel package, and not `makerel`
+    subPackages = ".";
+
+    passthru = {
+      updateScript = nix-update-script { };
+      tests.version = testers.testVersion {
+        package = self;
+        version = "v${version}";
+      };
+    };
+
+    meta = {
+      description = "Blast your Linux audio to DLNA receivers";
+      homepage = "https://github.com/ugjka/sblast";
+      # license is "MIT+NoAI": <https://github.com/ugjka/sblast/blob/main/LICENSE>
+      license = lib.licenses.unfree;
+      mainProgram = "sblast";
+      maintainers = with lib.maintainers; [ colinsane ];
+      platforms = lib.platforms.linux;
+    };
+  };
+in
+self
