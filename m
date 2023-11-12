From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/services.abstract: Fixup docs
Date: Sun, 12 Nov 2023 21:46:38 +0000
Message-ID: <267111.patch.85b69f3f567d@nixpkgs.nixlore.dev>
In-Reply-To: <267111@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111/commits/85b69f3f567d84d8057bd782a696c801bf419b3b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/abstract/instance/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/abstract/instance/generic.nix b/nixos/modules/services/abstract/instance/generic.nix
index 682696bb5688..15d4d29be255 100644
--- a/nixos/modules/services/abstract/instance/generic.nix
+++ b/nixos/modules/services/abstract/instance/generic.nix
@@ -10,7 +10,7 @@ in
       type = types.bool;
       default = true;
       description = ''
-        Whether to enable the service. A service is enabled by default, because you took the effort to import it.
+        Whether to enable the service. A service is enabled by default, because you took the effort to define its attribute.
       '';
     };
     process = mkOption {
@@ -26,6 +26,7 @@ in
           Path to an executable that launches a process in foreground mode.
         '';
         default = config.process;
+        defaultText = literalExpression "config.process";
       };
       args = lib.mkOption {
         type = types.listOf pathOrStr;
@@ -43,6 +44,7 @@ in
           Path to an executable that launches a process in daemon mode.
         '';
         default = config.process;
+        defaultText = literalExpression "config.process";
       };
       args = lib.mkOption {
         type = types.listOf pathOrStr;
