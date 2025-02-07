From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.httpx-sse: Disable broken test
Date: Fri, 07 Feb 2025 20:57:38 +0000
Message-ID: <380193.patch.44e0b0f33999@nixpkgs.nixlore.dev>
In-Reply-To: <380193@nixpkgs.nixlore.dev>
References: <380193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380193/commits/44e0b0f33999eb14331c27a93f7c6d449d02ce01
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-sse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/httpx-sse/default.nix b/pkgs/development/python-modules/httpx-sse/default.nix
index 622e8ae033d4..719c4518e486 100644
--- a/pkgs/development/python-modules/httpx-sse/default.nix
+++ b/pkgs/development/python-modules/httpx-sse/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage rec {
     sse-starlette
   ];
 
+  disabledTestPaths = [ "tests/test_asgi.py" ]; # tests/test_asgi.py::test_asgi_test - TypeError: AsyncClient.__init__() got an unexpected keyword argument 'app'
+
   meta = with lib; {
     description = "Consume Server-Sent Event (SSE) messages with HTTPX";
     homepage = "https://github.com/florimondmanca/httpx-sse";
