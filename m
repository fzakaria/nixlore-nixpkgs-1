From: "Ryota Kameoka" <ok@ryota-ka.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.streamLayeredImage: make `/tmp`
Date: Fri, 05 Apr 2024 07:36:55 +0000
Message-ID: <301755.patch.e1c3118e0492@nixpkgs.nixlore.dev>
In-Reply-To: <301755@nixpkgs.nixlore.dev>
References: <301755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301755/commits/e1c3118e0492552e1cd638be2a55cc8dee1bb0e2
X-GitHub-Login: ryota-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 86bd7e312cbd..ff678d8da766 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -949,6 +949,7 @@ rec {
           ];
           postBuild = ''
             mv $out old_out
+            mkdir -m 1777 old_out/tmp
             (cd old_out; eval "$extraCommands" )
 
             mkdir $out
