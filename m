From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ha-mcp: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:21:42 +0000
Message-ID: <601006.patch.e50db16c537b@nixpkgs.nixlore.dev>
In-Reply-To: <601006@nixpkgs.nixlore.dev>
References: <601006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601006/commits/e50db16c537b32b691cb7730a55d932e6e0f4007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211202142.AkHKFioalAfMBt6DmEzvYtafeE5bPb9jKhpO4M-ZuMc@z>

---
 pkgs/development/python-modules/ha-mcp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 75c1ff1c5d32..83e35abcda14 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -123,6 +123,8 @@ buildPythonPackage (finalAttrs: {
   ++ py-key-value-aio.optional-dependencies.memory
   ++ httpx.optional-dependencies.socks;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     bash
     gitMinimal
