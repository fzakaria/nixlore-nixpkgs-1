From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rdrview: add update script
Date: Sat, 28 Dec 2024 12:14:22 +0000
Message-ID: <368800.patch.2b7e55c396ee@nixpkgs.nixlore.dev>
In-Reply-To: <368800@nixpkgs.nixlore.dev>
References: <368800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368800/commits/2b7e55c396ee90cb4e8a46dfa9111b21c2fabd2e
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdrview/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rd/rdrview/package.nix b/pkgs/by-name/rd/rdrview/package.nix
index 5a45d695d60e..ad50b473490a 100644
--- a/pkgs/by-name/rd/rdrview/package.nix
+++ b/pkgs/by-name/rd/rdrview/package.nix
@@ -6,6 +6,7 @@
   curl,
   libseccomp,
   installShellFiles,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,4 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ djanatyn ];
     mainProgram = "rdrview";
   };
+
+  passthru.updateScript = nix-update-script { };
 })
