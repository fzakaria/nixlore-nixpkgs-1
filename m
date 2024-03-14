From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apptainer, singularity: rename prevAttrs -> previousAttrs
Date: Thu, 14 Mar 2024 09:07:54 +0000
Message-ID: <295828.patch.35c5b2237201@nixpkgs.nixlore.dev>
In-Reply-To: <295828@nixpkgs.nixlore.dev>
References: <295828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295828/commits/35c5b2237201ba6903284530316cab5c6f263b8a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/singularity/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 85992e2abce9..f4371abdfd28 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -272,8 +272,8 @@ in
     maintainers = with maintainers; [ jbedo ShamrockLee ];
     mainProgram = projectName;
   } // extraMeta;
-}).overrideAttrs (finalAttrs: prevAttrs: {
-  passthru = prevAttrs.passthru or { } // {
+}).overrideAttrs (finalAttrs: previousAttrs: {
+  passthru = previousAttrs.passthru or { } // {
     tests = {
       image-hello-cowsay = singularity-tools.buildImage {
         name = "hello-cowsay";
