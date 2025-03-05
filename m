From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mcp: allow network access on darwin to fix tests
Date: Wed, 05 Mar 2025 13:59:41 +0000
Message-ID: <387301.patch.82c4fb10d17a@nixpkgs.nixlore.dev>
In-Reply-To: <387301@nixpkgs.nixlore.dev>
References: <387301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387301/commits/82c4fb10d17a7bf8d6dddb6ee5b05b72e99d3ef8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 4862c9cc7d95..0cd8d583e6b2 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -75,6 +75,8 @@ buildPythonPackage rec {
     "test_command_execution"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${src.tag}";
     description = "Official Python SDK for Model Context Protocol servers and clients";
