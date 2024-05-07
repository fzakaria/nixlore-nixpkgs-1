From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/clash-verge: add cfg.serviceMode
Date: Tue, 07 May 2024 15:34:54 +0000
Message-ID: <309868.patch.88a0699dde3c@nixpkgs.nixlore.dev>
In-Reply-To: <309868@nixpkgs.nixlore.dev>
References: <309868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309868/commits/88a0699dde3cc4ddef1c54606529261a761dd7e1
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/clash-verge.nix      |  3 +++
 pkgs/by-name/cl/clash-verge-rev/package.nix | 11 +++++++++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
index 4425fe1a9fe7..cac3130aaef9 100644
--- a/nixos/modules/programs/clash-verge.nix
+++ b/nixos/modules/programs/clash-verge.nix
@@ -6,6 +6,7 @@
     package = lib.mkPackageOption pkgs "clash-verge" {};
     autoStart = lib.mkEnableOption "Clash Verge auto launch";
     tunMode = lib.mkEnableOption "Clash Verge TUN mode";
+    serviceMode = lib.mkEnableOption "Clash Verge service mode, exclusive to `clash-verge-rev`";
   };
 
   config =
@@ -28,6 +29,8 @@
         capabilities = "cap_net_bind_service,cap_net_admin=+ep";
         source = "${lib.getExe cfg.package}";
       };
+
+      systemd.packages = lib.mkIf cfg.serviceMode [cfg.package];
     };
 
   meta.maintainers = with lib.maintainers; [ zendo ];
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 8fc885c11ad9..090be326d448 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -12,6 +12,17 @@ clash-verge.overrideAttrs (old: rec {
     hash = "sha256-V6W7IJFa8UrbPWPS2tReecZ41oYvAqV4q0NBkkhUHbQ=";
   };
 
+  postInstall = let
+    serviceFile = fetchurl {
+      url = "https://raw.githubusercontent.com/clash-verge-rev/clash-verge-service/ebd4b31c08a05dd4e7404301f033bba2c4810dfe/src/systemd_service_unit.tmpl";
+      hash = "sha256-4w7i4jEV7Fv5TsCKl7skWnhjZeZQ9lfnkKrvPml2ej8=";
+    };
+  in ''
+    install -Dm644 ${serviceFile} $out/lib/systemd/system/clash-verge-service.service
+    substituteInPlace $out/lib/systemd/system/clash-verge-service.service \
+      --replace "{}" "$out/lib/clash-verge/resources/clash-verge-service"
+  '';
+
   meta = old.meta // (with lib; {
     homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
     maintainers = with maintainers; [ Guanran928 ];
