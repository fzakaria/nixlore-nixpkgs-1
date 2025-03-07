From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] globalping-cli: only build main package
Date: Fri, 07 Mar 2025 03:49:23 +0000
Message-ID: <387793.patch.adea14db63f6@nixpkgs.nixlore.dev>
In-Reply-To: <387793@nixpkgs.nixlore.dev>
References: <387793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387793/commits/adea14db63f60e9f7c7823cbb15b4f3a0c504ab6
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalping-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/globalping-cli/package.nix b/pkgs/by-name/gl/globalping-cli/package.nix
index d7703b016a5b..9ac4cb42b6e1 100644
--- a/pkgs/by-name/gl/globalping-cli/package.nix
+++ b/pkgs/by-name/gl/globalping-cli/package.nix
@@ -16,6 +16,7 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   env.CGO_ENABLED = 0;
+  subPackages = [ "." ];
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
   preCheck = ''
