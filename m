From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] d2: allow local networking on darwin for tests
Date: Fri, 11 Dec 2026 19:55:57 +0000
Message-ID: <600987.patch.0bac153b8c54@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987/commits/0bac153b8c54dd851f72e88856f4bdf206cfded6
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index e8a11b8e50ec..ea39dd503fe4 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -26,6 +26,9 @@ buildGo127Module (finalAttrs: {
   proxyVendor = true;
   vendorHash = "sha256-eX1yjG2AyaCPJkXTtIQtWQGykgutPCU17MMzqkpaf50=";
 
+  # Allow localhost binding in tests on Darwin sandbox (TestMCPImageAccess uses httptest).
+  __darwinAllowLocalNetworking = true;
+
   excludedPackages = [
     "./ci"
     "./e2etests"
