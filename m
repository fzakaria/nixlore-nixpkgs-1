From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanbound: fix build on darwin when sandboxed is enabled
Date: Sat, 12 Dec 2026 00:59:30 +0000
Message-ID: <601115.patch.2f495dd327a0@nixpkgs.nixlore.dev>
In-Reply-To: <601115@nixpkgs.nixlore.dev>
References: <601115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601115/commits/2f495dd327a0786fbef130f6de20170df9415db0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanbound/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index 83cc0fbb98d2..2da78fa88189 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -129,6 +129,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "humanbound" ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
