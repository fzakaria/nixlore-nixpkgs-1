From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] otf2: enableParallelBuilding and enableParallelChecking
Date: Tue, 11 Mar 2025 00:12:10 +0000
Message-ID: <388855.patch.d3ac34722160@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855/commits/d3ac34722160d09d22a1d8c97b94b5da8de5eee0
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otf2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ot/otf2/package.nix b/pkgs/by-name/ot/otf2/package.nix
index 385501c529f5..7477a1c5f49d 100644
--- a/pkgs/by-name/ot/otf2/package.nix
+++ b/pkgs/by-name/ot/otf2/package.nix
@@ -18,9 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-backend-test-runs"
   ];
 
+  enableParallelBuilding = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doCheck = true;
+  enableParallelChecking = true;
   doInstallCheck = true;
 
   versionCheckProgram = [ "${placeholder "out"}/bin/otf2-config" ];
