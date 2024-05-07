From: "Hannes Hornwall" <hannes@hornwall.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove modification of polkit policy.
Date: Tue, 07 May 2024 20:24:02 +0000
Message-ID: <309931.patch.0196fafd974a@nixpkgs.nixlore.dev>
In-Reply-To: <309931@nixpkgs.nixlore.dev>
References: <309931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309931/commits/0196fafd974a5086bb90b4250ee807c1379e58bf
X-GitHub-Login: Hornwall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not work with this modification but without it the
authentication works as expected.
---
 pkgs/tools/security/beyond-identity/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
index d8d7f2c967f4..cb3dcec44557 100644
--- a/pkgs/tools/security/beyond-identity/default.nix
+++ b/pkgs/tools/security/beyond-identity/default.nix
@@ -38,9 +38,6 @@ let
 
       rm -rf usr/share/doc
 
-      # https://github.com/NixOS/nixpkgs/issues/42117
-      sed -i -e 's/auth_self/yes/g' usr/share/polkit-1/actions/com.beyondidentity.endpoint.stepup.policy
-
       cp -ar usr/{bin,share} $out
       cp -ar opt/beyond-identity/bin $out/opt/beyond-identity
 
