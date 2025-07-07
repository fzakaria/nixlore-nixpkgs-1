From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3d: fix build after assimp update
Date: Mon, 07 Jul 2025 17:21:14 +0000
Message-ID: <423267.patch.1d903c2ec50d@nixpkgs.nixlore.dev>
In-Reply-To: <423267@nixpkgs.nixlore.dev>
References: <423267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423267/commits/1d903c2ec50dfbb790e0d517f00da6e50a22c57c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 99cfc4f31119..61e76ec1d8c8 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -43,6 +43,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/f3d-app/f3d/commit/3814f3356d888ce59bbe6eda0293c2de73b0c89a.patch";
       hash = "sha256-TeV8byIxX6PBEW06/sS7kHaSS99S88WiyzjHZ/Zh5x4=";
     })
+
+    # https://github.com/f3d-app/f3d/pull/2286
+    (fetchpatch {
+      name = "fix_assimp_6_0_configuration.patch";
+      url = "https://github.com/f3d-app/f3d/commit/9bed68ef2b5425c9600c81a7245f13ed2d4079b8.patch";
+      hash = "sha256-u4VQiTTgFSYxdJ3wvQUfSTt2fcsXBO3p15f/cNRRCHo=";
+    })
   ];
 
   nativeBuildInputs =
