From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! nixos/tests/systemd-hardening: init, test systemd hardening by checking exposure on a basic service
Date: Thu, 30 Jan 2025 11:55:55 +0000
Message-ID: <377958.patch.7a84935b53dd@nixpkgs.nixlore.dev>
In-Reply-To: <377958@nixpkgs.nixlore.dev>
References: <377958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377958/commits/7a84935b53ddd918cf0f6f038f35c68e50af8d49
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/tests/systemd-hardening: hardening revision
---
 nixos/tests/systemd-hardening.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-hardening.nix b/nixos/tests/systemd-hardening.nix
index 86cf9cca20b4..410ba60189eb 100644
--- a/nixos/tests/systemd-hardening.nix
+++ b/nixos/tests/systemd-hardening.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix (
       {
 
         systemd.services.unprivileged_service = {
-          lockdownByDefault = true;
+          lockdownByDefault = "rev1";
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             ExecStart = lib.getExe pkgs.hello;
