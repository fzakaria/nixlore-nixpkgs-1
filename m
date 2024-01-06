From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] singularity: only need libnvidia-container
Date: Sat, 06 Jan 2024 21:32:25 +0000
Message-ID: <279235.patch.bad857d62e93@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235/commits/bad857d62e93c69f94fddb08b32b3baa0f81a235
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...not the deprecated nvidia-docker wrapper
---
 pkgs/applications/virtualization/singularity/generic.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 9f17dc8eb03d..4ce98e27a59d 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -43,8 +43,7 @@ in
 , gpgme
 , libseccomp
 , libuuid
-  # This is for nvidia-container-cli
-, nvidia-docker
+, libnvidia-container
 , openssl
 , squashfsTools
 , squashfuse
@@ -137,7 +136,7 @@ in
     openssl
     squashfsTools # Required at build time by SingularityCE
   ]
-  ++ lib.optional enableNvidiaContainerCli nvidia-docker
+  ++ lib.optionals enableNvidiaContainerCli [ libnvidia-container ]
   ++ lib.optional enableSeccomp libseccomp
   ;
 
@@ -168,7 +167,7 @@ in
     squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
     squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
   ]
-  ++ lib.optional enableNvidiaContainerCli nvidia-docker
+  ++ lib.optionals enableNvidiaContainerCli [ libnvidia-container ]
   ;
 
   postPatch = ''
@@ -218,7 +217,7 @@ in
     ''}
     ${lib.optionalString (enableNvidiaContainerCli && projectName == "singularity") ''
       substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \
-        --replace "# nvidia-container-cli path =" "nvidia-container-cli path = ${nvidia-docker}/bin/nvidia-container-cli"
+        --replace "# nvidia-container-cli path =" "nvidia-container-cli path = ${libnvidia-container}/bin/nvidia-container-cli"
     ''}
     ${lib.optionalString (removeCompat && (projectName != "singularity")) ''
       unlink "$out/bin/singularity"
