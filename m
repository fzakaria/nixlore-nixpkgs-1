From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] feat(zarf): update zarf to binary retrieval
Date: Sat, 08 Mar 2025 19:06:07 +0000
Message-ID: <388272.patch.063063ea176d@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/063063ea176d044e8347ae536552cac4aed3c9e3
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 328b64a53e99..a9499ffbad71 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -58,3 +58,52 @@ buildGoModule rec {
     maintainers = with maintainers; [ ragingpastry ];
   };
 }
+
+
+{ lib, stdenv, fetchurl }:
+
+let
+  version = "0.49.1";
+
+  # Define the architecture-specific URLs
+  urls = {
+    "x86_64-linux" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_amd64";
+    "aarch64-linux" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_arm64";
+    "x86_64-darwin" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_amd64";
+    "aarch64-darwin" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_arm64";
+  };
+
+  # Define architecture-specific hashes (update these with correct hashes)
+  hashes = {
+    "x86_64-linux" = "sha256-UPDATE_THIS_HASH_AMD64";
+    "aarch64-linux" = "sha256-UPDATE_THIS_HASH_ARM64";
+    "x86_64-darwin" = "sha256-UPDATE_THIS_HASH_MAC_AMD64";
+    "aarch64-darwin" = "sha256-UPDATE_THIS_HASH_MAC_ARM64";
+  };
+
+  # Select the correct binary URL and hash for the current system
+  platform = stdenv.hostPlatform.system;
+  src = fetchurl {
+    url = urls.${platform} or (throw "Unsupported platform: ${platform}");
+    sha256 = hashes.${platform} or (throw "Missing hash for platform: ${platform}");
+  };
+
+in stdenv.mkDerivation {
+  pname = "zarf";
+  inherit version src;
+
+  nativeBuildInputs = [];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 $src $out/bin/zarf
+  '';
+
+  meta = with lib; {
+    description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
+    homepage = "https://github.com/zarf-dev/zarf";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ragingpastry ];
+    platforms = builtins.attrNames urls; # Automatically set supported platforms
+  };
+}
