From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] conftest: allow local networking in darwin sandbox for testing
Date: Thu, 10 Jul 2025 09:15:00 +0000
Message-ID: <423994.patch.3705087b5488@nixpkgs.nixlore.dev>
In-Reply-To: <423994@nixpkgs.nixlore.dev>
References: <423994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423994/commits/3705087b5488ad3e650be5336ee0ae802d40aab6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conftest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/conftest/package.nix b/pkgs/by-name/co/conftest/package.nix
index 5446094dedec..f7ddb73e8bf8 100644
--- a/pkgs/by-name/co/conftest/package.nix
+++ b/pkgs/by-name/co/conftest/package.nix
@@ -13,6 +13,8 @@ buildGoModule (finalAttrs: {
   pname = "conftest";
   version = "0.62.0";
 
+  __darwinAllowLocalNetworking = true; # required for tests
+
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "conftest";
