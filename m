From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixosTests.seatd: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:49 +0000
Message-ID: <279009.patch.8e9793cb9c87@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/8e9793cb9c878c574beae0c3dd7d9408a333af0a
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/seatd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
index d8f447c93bb6..988cd0d9984a 100644
--- a/nixos/tests/seatd.nix
+++ b/nixos/tests/seatd.nix
@@ -43,6 +43,10 @@ in
     services.seatd.enable = true;
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   testScript = ''
     machine.wait_for_file("/tmp/foot_started")
     machine.succeed("test $(seatd-client-pid) = $(pgrep dwl)")
