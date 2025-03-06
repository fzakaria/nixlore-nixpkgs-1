From: "Carl Calaquian" <camcalaquian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use tag instead of rev
Date: Thu, 06 Mar 2025 08:04:51 +0000
Message-ID: <387533.patch.1230a3682e3c@nixpkgs.nixlore.dev>
In-Reply-To: <387533@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533/commits/1230a3682e3c817d697e5960a9c43338f18589d5
X-GitHub-Login: camcalaquian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ory-hydra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
index 79fa86d6c78c..70d917bae555 100644
--- a/pkgs/by-name/or/ory-hydra/package.nix
+++ b/pkgs/by-name/or/ory-hydra/package.nix
@@ -10,7 +10,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "ory";
     repo = "hydra";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-f/pBRrFMfpcYSfejIGpCD5Kywtg5oyovw5RemvRDPTs=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X github.com/ory/hydra/v2/driver/config.Version=${version}"
-    "-X github.com/ory/hydra/v2/driver/config.Commit=${src.rev}"
+    "-X github.com/ory/hydra/v2/driver/config.Commit=${src.tag}"
   ];
 
   meta = {
