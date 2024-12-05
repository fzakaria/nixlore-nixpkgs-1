From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flutter: discourage use of 'flutter' with unpinned version
Date: Thu, 05 Dec 2024 03:06:42 +0000
Message-ID: <361950.patch.8722f4d6d1a5@nixpkgs.nixlore.dev>
In-Reply-To: <361950@nixpkgs.nixlore.dev>
References: <361950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361950/commits/8722f4d6d1a59379e6c20ea8392cbbe217653ab8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building flutter applications with different major flutter versions is
prone to build failure and more hidden UI glitches. Therefore, we do not
recommend using the unpinned flutter version anymore. This has been
stated in the documentation before, but from now on we will disallow
in-tree use. Use cases out of Nixpkgs should evaluate the rationale of
unpinned version by themselves.
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88249e9ca3d3..0299e9a26a2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -630,6 +630,7 @@ mapAliases {
   flatbuffers_2_0 = flatbuffers; # Added 2022-05-12
   flatcam = throw "flatcam has been removed because it is unmaintained since 2022 and doesn't support Python > 3.10"; # Added 2025-01-25
   flow-editor = flow-control; # Added 2025-03-05
+  flutter = flutterPackages.stable; # preserve, reason: discouraged to pin version but still valid to use
   flutter313 = throw "flutter313 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   flutter316 = throw "flutter316 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   flutter319 = throw "flutter319 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-12-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9db7b3296139..8882b477c3ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5951,7 +5951,8 @@ with pkgs;
     callPackage ../development/compilers/flutter { useNixpkgsEngine = true; }
   );
   flutterPackages = flutterPackages-bin;
-  flutter = flutterPackages.stable;
+  # This is moved to aliases.nix to avoid unpinned use in-tree
+  # flutter = flutterPackages.stable;
   flutter329 = flutterPackages.v3_29;
   flutter327 = flutterPackages.v3_27;
   flutter326 = flutterPackages.v3_26;
