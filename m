From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: link with libiconv on darwin
Date: Sun, 27 Oct 2024 01:29:28 +0000
Message-ID: <351546.patch.97b3156f6320@nixpkgs.nixlore.dev>
In-Reply-To: <351546@nixpkgs.nixlore.dev>
References: <351546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351546/commits/97b3156f6320c8e42f45ea9a62565bc2d0fe6b80
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276133321/nixlog/2
---
 pkgs/applications/version-management/gitstatus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/gitstatus/default.nix b/pkgs/applications/version-management/gitstatus/default.nix
index 2170526c4ec5..cc6037d16c21 100644
--- a/pkgs/applications/version-management/gitstatus/default.nix
+++ b/pkgs/applications/version-management/gitstatus/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-b+9bwJ87VV6rbOPobkwMkDXGH34STjYPlt8wCRR5tEc=";
   };
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-liconv";
+  };
+
   buildInputs = [ (callPackage ./romkatv_libgit2.nix { }) ];
 
   postPatch = ''
