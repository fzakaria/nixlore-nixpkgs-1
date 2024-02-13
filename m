From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidiaCtkPackages: fix misinterpreted ldflags
Date: Tue, 13 Feb 2024 16:04:55 +0000
Message-ID: <288588.patch.a14694db37a6@nixpkgs.nixlore.dev>
In-Reply-To: <288588@nixpkgs.nixlore.dev>
References: <288588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288588/commits/a14694db37a6fab04244a4096c30cfcddd16d12a
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eeb1b2ffec93af5e5d7ac87530e4f32ccf8926ab has completely misinterpreted the flags
---
 .../virtualization/nvidia-container-toolkit/default.nix   | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
index eac11627bacf..451ddb4906bc 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
@@ -78,9 +78,11 @@ buildGoModule rec {
   # https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L64
   ldflags = [
     "-extldflags=-Wl,-z,lazy" # May be redunandant, cf. `man ld`: "Lazy binding is the default".
-    "--strip-all" # May be redundant. Upstream: "-s".
-    # Omitting the upstream flag: "-w" (suppresses errors and warnings).
-    "--discard-locals" # May be redundant. Upstream: "-X".
+    "-s" # "disable symbol table"
+    "-w" # "disable DWARF generation"
+
+    # "-X name=value"
+    "-X"
     "${cliVersionPackage}.version=${version}"
   ];
 
