From: "Break Yang" <BreakDS@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update pkgs/development/python-modules/flashinfer/default.nix
Date: Sun, 18 May 2025 23:39:05 +0000
Message-ID: <408555.patch.a792e3cc6e3c@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555/commits/a792e3cc6e3c660912942a24af937071c1b594a9
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 pkgs/development/python-modules/flashinfer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index 09b74b3ba3c8..50bb5b345984 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -87,6 +87,7 @@ buildPythonPackage {
   ];
 
   meta = with lib; {
+    broken = !torch.cudaSupport || !config.cudaSupport;
     homepage = "https://flashinfer.ai/";
     description = "Library and kernel generator for Large Language Models";
     longDescription = ''
