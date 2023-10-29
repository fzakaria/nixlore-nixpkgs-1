From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: don't use absolute path for `echo`
Date: Sun, 29 Oct 2023 02:04:23 +0000
Message-ID: <264073.patch.78aa55991398@nixpkgs.nixlore.dev>
In-Reply-To: <264073@nixpkgs.nixlore.dev>
References: <264073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264073/commits/78aa55991398d7e1ddbe9aa8737bd80b07fcb7c0
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fix pending - https://github.com/netdata/netdata/pull/16300
---
 pkgs/tools/system/netdata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index aaa597d4c786..3c48c53bf90c 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -118,6 +118,10 @@ stdenv.mkDerivation rec {
   ];
 
   postFixup = ''
+    # remove once https://github.com/netdata/netdata/pull/16300 merged
+    substituteInPlace $out/bin/netdata-claim.sh \
+      --replace /bin/echo echo
+
     wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
     wrapProgram $out/libexec/netdata/plugins.d/cgroup-network-helper.sh --prefix PATH : ${lib.makeBinPath [ bash ]}
     wrapProgram $out/bin/netdatacli --set NETDATA_PIPENAME /run/netdata/ipc
