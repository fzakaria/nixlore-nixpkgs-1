From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trojan-go: enable go debug binary stripping
Date: Thu, 24 Apr 2025 17:44:54 +0000
Message-ID: <401509.patch.c73b41799866@nixpkgs.nixlore.dev>
In-Reply-To: <401509@nixpkgs.nixlore.dev>
References: <401509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401509/commits/c73b41799866f1412a6186f78590b981975aef98
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/trojan-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
index 7724ca0924a6..f11abb725c66 100644
--- a/pkgs/by-name/tr/trojan-go/package.nix
+++ b/pkgs/by-name/tr/trojan-go/package.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
   vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
 
   ldflags = [
+    "-s"
+    "-w"
     "-X github.com/p4gefau1t/trojan-go/constant.Version=v${version}"
     "-X github.com/p4gefau1t/trojan-go/constant.Commit=v${version}"
   ];
