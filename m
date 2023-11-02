From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] fixup
Date: Thu, 02 Nov 2023 07:59:00 +0000
Message-ID: <264967.patch.a56ccabd9cc8@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/a56ccabd9cc8aef69b30a6f98cc3303b23d7c4be
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/knot.nix   | 4 ++++
 nixos/tests/quorum.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 968355c2af51..61bb8b8b2167 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -117,6 +117,10 @@ in {
           { address = "fd00::2"; prefixLength = 64; }
         ];
       };
+
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
+
       services.knot.enable = true;
       services.knot.keyFiles = [ tsigFile ];
       services.knot.extraArgs = [ "-v" ];
diff --git a/nixos/tests/quorum.nix b/nixos/tests/quorum.nix
index 31669eb7fc38..071c180454bd 100644
--- a/nixos/tests/quorum.nix
+++ b/nixos/tests/quorum.nix
@@ -31,6 +31,10 @@ in
 
   nodes = {
     machine = { ... }: {
+
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
+
       services.quorum = {
         enable = true;
         permissioned = false;
