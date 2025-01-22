From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] licensor: remove
Date: Wed, 22 Jan 2025 21:28:15 +0000
Message-ID: <375938.patch.adf5b8a9071c@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/adf5b8a9071c25f53d75813a94ffd3d73d78a663
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/li/licensor/package.nix | 32 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/li/licensor/package.nix

diff --git a/pkgs/by-name/li/licensor/package.nix b/pkgs/by-name/li/licensor/package.nix
deleted file mode 100644
index 0e69041844e1..000000000000
--- a/pkgs/by-name/li/licensor/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "licensor";
-  version = "unstable-2021-02-03";
-
-  src = fetchFromGitHub {
-    owner = "raftario";
-    repo = pname;
-    rev = "1897882a708ec6ed65a9569ae0e07d6ea576c652";
-    sha256 = "0x0lkfrj7jka0p6nx6i9syz0bnzya5z9np9cw09zm1c9njv9mm32";
-  };
-
-  cargoHash = "sha256-gEOMOb2VRx0cFnzmfKBh9W1FoI4Nr7/PW4GQnldoxsA=";
-
-  # https://github.com/raftario/licensor/issues/67
-  postPatch = ''
-    sed "/Copyright (c) 2021/s/2021/$(date +%Y)/" -i tests/integration.rs
-  '';
-
-  meta = with lib; {
-    description = "Write licenses to stdout";
-    homepage = "https://github.com/raftario/licensor";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
-    mainProgram = "licensor";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c15766780974..54a3db7d0a87 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -730,6 +730,7 @@ mapAliases {
   libxplayer-plparser = throw "libxplayer-plparser has been removed as the upstream project was archived"; # Added 2024-12-27
   libyamlcpp = yaml-cpp; # Added 2023-01-29
   libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
+  licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
   limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-25
