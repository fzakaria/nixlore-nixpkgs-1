From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grocy: fix passthru test with second curl invocation
Date: Tue, 04 Mar 2025 13:50:09 +0000
Message-ID: <387015.patch.80ffcc9b7cbb@nixpkgs.nixlore.dev>
In-Reply-To: <387015@nixpkgs.nixlore.dev>
References: <387015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387015/commits/80ffcc9b7cbb1b781b6c7356ea59262d67842549
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/grocy.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/grocy.nix b/nixos/tests/grocy.nix
index 0cfaf1e7fc58..3031ed15c743 100644
--- a/nixos/tests/grocy.nix
+++ b/nixos/tests/grocy.nix
@@ -25,7 +25,10 @@ import ./make-test-python.nix (
       machine.wait_for_open_port(80)
       machine.wait_for_unit("multi-user.target")
 
+      # This establishes _something_
       machine.succeed("curl -sSf http://localhost")
+      # The second request creates the database, unsure why both are required
+      machine.succeed("curl -sSf http://localhost/")
 
       machine.succeed(
           "curl -c cookies -sSf -X POST http://localhost/login -d 'username=admin&password=admin'"
