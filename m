From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: unbreak on aarch64-linux
Date: Tue, 08 Apr 2025 20:11:00 +0000
Message-ID: <397205.patch.563c329bedb0@nixpkgs.nixlore.dev>
In-Reply-To: <397205@nixpkgs.nixlore.dev>
References: <397205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397205/commits/563c329bedb084e49f6bc11da2bde02982169cff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `onnxruntime` was updated to v1.21.0 the
`piper-tts` started failing inside the nixbld due to
the missing `/sys` directory. This is likely related to
<https://github.com/microsoft/onnxruntime/issues/10038>.
---
 pkgs/by-name/ca/calibre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 97927b9289ea..a862150743a5 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -219,6 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
       $ETN 'test_qt'  # we don't include svg or webp support
       $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
       $ETN 'test_websocket_basic'  # flakey
+      ${lib.optionalString stdenv.hostPlatform.isAarch64 "$ETN 'test_piper'"} # https://github.com/microsoft/onnxruntime/issues/10038
       ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
     )
 
