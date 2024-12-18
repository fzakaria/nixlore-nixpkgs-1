From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovn: fix missing ovs-lib
Date: Wed, 18 Dec 2024 01:35:43 +0000
Message-ID: <366037.patch.ce22625a2de7@nixpkgs.nixlore.dev>
In-Reply-To: <366037@nixpkgs.nixlore.dev>
References: <366037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366037/commits/ce22625a2de7bc58705ce1ca0f00b8bf96684bee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6b67ff6b9456e7863d9954576fd0a5acd3bd787)
---
 pkgs/by-name/ov/ovn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 6f501da7d319..2f8512778db7 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -64,6 +64,11 @@ stdenv.mkDerivation rec {
     procps
   ];
 
+  postInstall = ''
+    mkdir -vp $out/share/openvswitch/scripts
+    cp ovs/utilities/ovs-lib $out/share/openvswitch/scripts
+  '';
+
   # https://docs.ovn.org/en/latest/topics/testing.html
   preCheck = ''
     export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
