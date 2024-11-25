From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/monero: Add package option
Date: Mon, 25 Nov 2024 22:03:33 +0000
Message-ID: <359130.patch.f07cd9349557@nixpkgs.nixlore.dev>
In-Reply-To: <359130@nixpkgs.nixlore.dev>
References: <359130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359130/commits/f07cd93495571a4bf60ca2a59376f268f8738683
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/monero.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index 5cb418a9f1e6..df4685d6efb6 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -50,6 +50,8 @@ in
 
       enable = lib.mkEnableOption "Monero node daemon";
 
+      package = lib.mkPackageOption pkgs "Monero" { default = [ "monero-cli" ]; };
+
       dataDir = lib.mkOption {
         type = lib.types.str;
         default = "/var/lib/monero";
@@ -220,7 +222,7 @@ in
       serviceConfig = {
         User  = "monero";
         Group = "monero";
-        ExecStart = "${pkgs.monero-cli}/bin/monerod --config-file=${configFile} --non-interactive";
+        ExecStart = "${cfg.package}/bin/monerod --config-file=${configFile} --non-interactive";
         Restart = "always";
         SuccessExitStatus = [ 0 1 ];
       };
