From: "j-brn" <me@jbrn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kvmfr: backport security fix for potential buffer overflow
Date: Wed, 31 Jul 2024 06:08:43 +0000
Message-ID: <331206.patch.71142ee93bde@nixpkgs.nixlore.dev>
In-Reply-To: <331206@nixpkgs.nixlore.dev>
References: <331206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331206/commits/71142ee93bde866d7790552d6d4a4e07b4baf849
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvmfr/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 77739f06cc17..a527351262be 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -16,6 +16,14 @@ stdenv.mkDerivation {
       hash = "sha256-97nZsIH+jKCvSIPf1XPf3i8Wbr24almFZzMOhjhLOYk=";
       stripLen = 1;
     })
+
+    # securtiy patch for potential buffer overflow
+    # https://github.com/gnif/LookingGlass/issues/1133
+    (fetchpatch {
+      url = "https://github.com/gnif/LookingGlass/commit/3ea37b86e38a87ee35eefb5d8fcc38b8dc8e2903.patch";
+      hash = "sha256-Kk1gN1uB86ZJA374zmzM9dwwfMZExJcix3hee7ifpp0=";
+      stripLen = 1;
+    })
   ];
 
   makeFlags = [
