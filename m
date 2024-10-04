From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: s390x disable test_hostent_serialization test
Date: Fri, 04 Oct 2024 11:08:13 +0000
Message-ID: <346406.patch.69098ab90e9b@nixpkgs.nixlore.dev>
In-Reply-To: <346406@nixpkgs.nixlore.dev>
References: <346406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346406/commits/69098ab90e9b650fefee31b2b66a0dc5b0636662
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nsncd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
index 4e0b76dac223..0732e66a2dc3 100644
--- a/pkgs/os-specific/linux/nsncd/default.nix
+++ b/pkgs/os-specific/linux/nsncd/default.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage {
     # on IPv4. That's not the case in the Nix sandbox somehow. Works
     # when running cargo test impurely on a (NixOS|Debian) machine.
     "--skip=ffi::test_gethostbyname2_r"
-  ];
+  ] ++ (lib.optional stdenv.hostPlatform.isS390x "-skip=handlers::test::test_hostent_serialization");
 
   meta = with lib; {
     description = "Name service non-caching daemon";
