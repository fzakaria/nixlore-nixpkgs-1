From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrw: mark as broken on darwin
Date: Sat, 15 Mar 2025 13:47:07 +0000
Message-ID: <390133.patch.61d3ef9c7c03@nixpkgs.nixlore.dev>
In-Reply-To: <390133@nixpkgs.nixlore.dev>
References: <390133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390133/commits/61d3ef9c7c0363580a432b76717d4226b652a81b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index b1d40a947644..375c3f1e3be9 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -72,5 +72,9 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ kragniz ];
     platforms = lib.platforms.all;
     mainProgram = "rwgame";
+    badPlatforms = [
+      # error: implicit instantiation of undefined template 'std::char_traits<unsigned short>'
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
