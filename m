From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/keycloak: raise memory size in tests to 2047M
Date: Sat, 29 Jun 2024 23:23:44 +0000
Message-ID: <323480.patch.cabf81a26f20@nixpkgs.nixlore.dev>
In-Reply-To: <323480@nixpkgs.nixlore.dev>
References: <323480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323480/commits/cabf81a26f202662a57844ab23880dfe07394065
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 937d3964c905ce30cf227da1ccc826b6821214cc)
---
 nixos/tests/keycloak.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 67b412c80961..aeb851174219 100644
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
