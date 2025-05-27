From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/repart: update zeekstd command
Date: Tue, 27 May 2025 18:10:33 +0000
Message-ID: <411481.patch.0134a1d44213@nixpkgs.nixlore.dev>
In-Reply-To: <411481@nixpkgs.nixlore.dev>
References: <411481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411481/commits/0134a1d44213d5df00e53d418630b52c65a6b325
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index 186edd05ede9..e62db75caf8f 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -126,7 +126,7 @@ let
       "zstd" = "zstd --no-progress --threads=$NIX_BUILD_CORES -${toString compression.level}";
       "xz" = "xz --keep --verbose --threads=$NIX_BUILD_CORES -${toString compression.level}";
       "zstd-seekable" =
-        "zeekstd --quiet --max-frame-size 2M --compression-level ${toString compression.level}";
+        "zeekstd --no-progress --frame-size 2M --compression-level ${toString compression.level}";
     }
     ."${compression.algorithm}";
 in
