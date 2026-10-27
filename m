From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/42] beamerpresenter: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:27 +0000
Message-ID: <579597.patch.306e8348ea3d@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/306e8348ea3dc08219e76b207d7ecfb0d7190e23
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091927.o2ahJP5m46AkaMCKhSRaIF8JSE-6rHoBDbfFHPx3EZ8@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/be/beamerpresenter/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/be/beamerpresenter/package.nix b/pkgs/by-name/be/beamerpresenter/package.nix
index 365984034f72..57c12617ce7f 100644
--- a/pkgs/by-name/be/beamerpresenter/package.nix
+++ b/pkgs/by-name/be/beamerpresenter/package.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DQT_VERSION_MAJOR=${lib.versions.major qt6.qtbase.version}"
   ];
 
+  postInstall = ''
+    install -Dm644 ../packaging/io.github.stiglers_eponym.BeamerPresenter.metainfo.xml -t $out/share/metainfo
+  '';
+
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
