From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/keycloak: raise memory size in tests to 2047M
Date: Fri, 04 Oct 2024 14:18:14 +0000
Message-ID: <346439.patch.937d3964c905@nixpkgs.nixlore.dev>
In-Reply-To: <346439@nixpkgs.nixlore.dev>
References: <346439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346439/commits/937d3964c905ce30cf227da1ccc826b6821214cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keycloak.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 8fbab8ffae21..baed9419061d 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -20,6 +20,8 @@ let
 
       nodes = {
         keycloak = { config, ... }: {
+          virtualisation.memorySize = 2047;
+
           security.pki.certificateFiles = [
             certs.ca.cert
           ];
