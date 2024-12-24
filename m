From: "Junji Hashimoto" <junji.hashimoto@gree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.sysinfo: Disable the test. Metrics are not collected properly on the sandbox of macOS.
Date: Tue, 24 Dec 2024 20:45:44 +0000
Message-ID: <367998.patch.0145fac03b41@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998/commits/0145fac03b41ddc9ef961d507af19b6ca0f93268
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index e65e33a8cc11..fec2d81f3bf0 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -388,6 +388,8 @@ self: super: ({
   http-reverse-proxy = dontCheck super.http-reverse-proxy;
   servant-auth-server = dontCheck super.servant-auth-server;
 
+  sysinfo = dontCheck super.sysinfo;
+
 } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {  # aarch64-darwin
 
   # Workarounds for justStaticExecutables on aarch64-darwin. Since dead code
