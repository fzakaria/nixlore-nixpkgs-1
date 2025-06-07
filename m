From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libykclient: drop
Date: Sat, 07 Jun 2025 03:20:28 +0000
Message-ID: <414629.patch.16fd573e7073@nixpkgs.nixlore.dev>
In-Reply-To: <414629@nixpkgs.nixlore.dev>
References: <414629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414629/commits/16fd573e70734fd7bda9ec8da065cbe8d5bf6c19
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libykclient/package.nix | 35 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/li/libykclient/package.nix

diff --git a/pkgs/by-name/li/libykclient/package.nix b/pkgs/by-name/li/libykclient/package.nix
deleted file mode 100644
index a35a5a92a490..000000000000
--- a/pkgs/by-name/li/libykclient/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  help2man,
-  curl,
-}:
-
-stdenv.mkDerivation {
-  pname = "libykclient";
-  version = "unstable-2019-03-18";
-  src = fetchFromGitHub {
-    owner = "Yubico";
-    repo = "yubico-c-client";
-    rev = "ad9eda6aac4c3f81784607c30b971f4a050b5c2e";
-    sha256 = "01b19jgv2lypih6lhw9yjjsfl8q1ahl955vhr2ai8ccshh0050yj";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    help2man
-  ];
-  buildInputs = [ curl ];
-
-  meta = with lib; {
-    description = "Yubikey C client library";
-    mainProgram = "ykclient";
-    homepage = "https://developers.yubico.com/yubico-c-client";
-    license = licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c2d6af9e37e..6b6abdc017c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1050,6 +1050,7 @@ mapAliases {
   libxplayer-plparser = throw "libxplayer-plparser has been removed as the upstream project was archived"; # Added 2024-12-27
   libyamlcpp = yaml-cpp; # Added 2023-01-29
   libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
+  libykclient = throw "'libykclient' has been removed due to being archived upstream."; # Added 2025-06-07
   libzapojit = throw "'libzapojit' has been removed due to lack of upstream maintenance and archival"; # Added 2025-04-16
   licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
