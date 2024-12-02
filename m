From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uncover: refactor
Date: Mon, 02 Dec 2024 23:04:12 +0000
Message-ID: <361247.patch.9006a164116e@nixpkgs.nixlore.dev>
In-Reply-To: <361247@nixpkgs.nixlore.dev>
References: <361247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361247/commits/9006a164116e1d473780b6c010e5a082c61b46ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add ldflags
- add mainProgram
---
 pkgs/by-name/un/uncover/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/uncover/package.nix b/pkgs/by-name/un/uncover/package.nix
index 0aaff376e018..e2c660c90b91 100644
--- a/pkgs/by-name/un/uncover/package.nix
+++ b/pkgs/by-name/un/uncover/package.nix
@@ -10,13 +10,20 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
-    repo = pname;
+    repo = "uncover";
     rev = "refs/tags/v${version}";
     hash = "sha256-avGbawIeh7ZUtacRLo/tLz4D6U7JAlu9BXDYu/xvoa0=";
   };
 
   vendorHash = "sha256-93iXho+WCQyhw9DoLgo9ZKiPrd88D2ibgp1M9uP7bUU=";
 
+  subPackages = [ "cmd/uncover" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   meta = with lib; {
     description = "API wrapper to search for exposed hosts";
     longDescription = ''
@@ -29,5 +36,6 @@ buildGoModule rec {
     changelog = "https://github.com/projectdiscovery/uncover/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "uncover";
   };
 }
