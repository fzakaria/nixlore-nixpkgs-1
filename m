From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] badchars: add passthru.updateScript
Date: Sun, 05 Jan 2025 21:03:46 +0000
Message-ID: <371253.patch.9b308dc1b21c@nixpkgs.nixlore.dev>
In-Reply-To: <371253@nixpkgs.nixlore.dev>
References: <371253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371253/commits/9b308dc1b21caf610e65ed08f8c4fe9828fd3a5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/badchars/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/badchars/default.nix b/pkgs/tools/security/badchars/default.nix
index 5f29d98f5707..173b609cf883 100644
--- a/pkgs/tools/security/badchars/default.nix
+++ b/pkgs/tools/security/badchars/default.nix
@@ -21,6 +21,8 @@ python3.pkgs.buildPythonApplication rec {
   # no tests are available and it can't be imported (it's only a script, not a module)
   doCheck = false;
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "HEX badchar generator for different programming languages";
     longDescription = ''
