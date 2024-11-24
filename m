From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apptainer.tests.image-hello-cowsay: remove obsolete `rmdir "$out"`
Date: Sun, 24 Nov 2024 12:49:58 +0000
Message-ID: <358705.patch.4e2ce1ba9440@nixpkgs.nixlore.dev>
In-Reply-To: <358705@nixpkgs.nixlore.dev>
References: <358705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358705/commits/4e2ce1ba944026460925a0f4271f6799a88a5417
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 2a6716962879..f85e9745d782 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -99,7 +99,6 @@ lib.makeExtensible (final: {
             inherit memSize;
           }
           ''
-            rmdir "$out"
             mkdir workspace
             mkfs -t ext3 -b 4096 /dev/${vmTools.hd}
             mount /dev/${vmTools.hd} workspace
