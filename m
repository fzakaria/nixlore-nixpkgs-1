From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] paretosecurity: 0.2.23 -> 0.2.27
Date: Sat, 07 Jun 2025 21:07:30 +0000
Message-ID: <414844.patch.e3d34c66f8f6@nixpkgs.nixlore.dev>
In-Reply-To: <414844@nixpkgs.nixlore.dev>
References: <414844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414844/commits/e3d34c66f8f6cd1c05987daeca7394bea8db8d62
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22dbe6bd1c0ea8fcef9d12dc2fea354492721002)
---
 nixos/tests/paretosecurity.nix             | 4 +---
 pkgs/by-name/pa/paretosecurity/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/paretosecurity.nix b/nixos/tests/paretosecurity.nix
index 5f9562013011..4bafcf1c1f8c 100644
--- a/nixos/tests/paretosecurity.nix
+++ b/nixos/tests/paretosecurity.nix
@@ -126,8 +126,6 @@
     xfce.wait_for_text("Pareto Security")
 
     # Test 6: paretosecurity:// URL handler is registered
-    xfce.execute("su - alice -c 'xdg-open paretosecurity://foo >/dev/null &'")
-    xfce.wait_for_text("Failed to add device")
-
+    xfce.succeed("su - alice -c 'xdg-open paretosecurity://foo'")
   '';
 }
diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index 0fa9e08fa4ce..05211c8098fe 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -17,16 +17,16 @@ buildGoModule (finalAttrs: {
     webkitgtk_4_1
   ];
   pname = "paretosecurity";
-  version = "0.2.23";
+  version = "0.2.27";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
     repo = "agent";
     rev = finalAttrs.version;
-    hash = "sha256-jqjfaTvbwp/3P3E7eYv8CFaaYNjPfnbrFIzD6JcccV4=";
+    hash = "sha256-dYQNSzovWCX7sj7VjgBc5GHz+5dKLTiB5pvbVSLMyqY=";
   };
 
-  vendorHash = "sha256-v9M1CX6mIK8MdaI5TVa0Uc+HnIy+oCg+vYlH3eU809Q=";
+  vendorHash = "sha256-PhuHRs0PjIJqY3ZBC4ga7zFxgf57xfPjJ3VIDaA61F0";
   proxyVendor = true;
 
   # Skip building the Windows installer
