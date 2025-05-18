From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gojo: add installCheck
Date: Sun, 18 May 2025 09:08:34 +0000
Message-ID: <408300.patch.f85a596e6e3a@nixpkgs.nixlore.dev>
In-Reply-To: <408300@nixpkgs.nixlore.dev>
References: <408300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408300/commits/f85a596e6e3a18c9f19731a33b71546de6be10bc
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/gojo/package.nix b/pkgs/by-name/go/gojo/package.nix
index c970aba7ff3f..7c6707420dbd 100644
--- a/pkgs/by-name/go/gojo/package.nix
+++ b/pkgs/by-name/go/gojo/package.nix
@@ -23,6 +23,10 @@ buildGoModule rec {
     versionCheckHook
   ];
   versionCheckProgramArg = "-v";
+  postInstallCheck = ''
+    $out/bin/gojo -V > /dev/null
+    seq 1 10 | $out/bin/gojo -a | grep '^\[1,2,3,4,5,6,7,8,9,10\]$' > /dev/null
+  '';
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
