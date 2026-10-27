From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] feather: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:35 +0000
Message-ID: <579597.patch.864f610498c8@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/864f610498c8878463e786d12fe745e972362214
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091935.N2h5YT0Oyh42cbRyNansPbfRByWDWPf2VN8gvUANc7g@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fe/feather/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
index bc5dec932782..e2fcc1f60663 100644
--- a/pkgs/by-name/fe/feather/package.nix
+++ b/pkgs/by-name/fe/feather/package.nix
@@ -72,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DTOR_VERSION=${tor.version}"
   ];
 
+  postInstall = ''
+    install -Dm644 ../contrib/flatpak/share/metainfo/org.featherwallet.Feather.metainfo.xml -t $out/share/metainfo
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = ''
