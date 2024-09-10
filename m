From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeInitrdNG: fixup `contents` documentation
Date: Tue, 10 Sep 2024 19:34:08 +0000
Message-ID: <341082.patch.c7bb47aac18f@nixpkgs.nixlore.dev>
In-Reply-To: <341082@nixpkgs.nixlore.dev>
References: <341082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341082/commits/c7bb47aac18f30a4f1780089f189f47a65e283c4
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/make-initrd-ng.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
index c70e9cc6dc2e..b0b0143c5ca9 100644
--- a/pkgs/build-support/kernel/make-initrd-ng.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng.nix
@@ -37,9 +37,9 @@ in
 , extension ? _compressorMeta.extension or
     (throw "Unrecognised compressor ${_compressorName}, please specify filename extension")
 
-# List of { object = path_or_derivation; symlink = "/path"; }
+# List of { source = path_or_derivation; target = "/path"; }
 # The paths are copied into the initramfs in their nix store path
-# form, then linked at the root according to `symlink`.
+# form, then linked at the root according to `target`.
 , contents
 
 # List of uncompressed cpio files to prepend to the initramfs. This
