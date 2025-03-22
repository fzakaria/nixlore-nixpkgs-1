From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snakefmt: relax dependencies
Date: Sat, 22 Mar 2025 15:23:16 +0000
Message-ID: <392121.patch.6e751da348fd@nixpkgs.nixlore.dev>
In-Reply-To: <392121@nixpkgs.nixlore.dev>
References: <392121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392121/commits/6e751da348fd6f9ef76f50d4f26d6aeb73c6cba0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakefmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
index b2972cd6697e..44735da75e42 100644
--- a/pkgs/by-name/sn/snakefmt/package.nix
+++ b/pkgs/by-name/sn/snakefmt/package.nix
@@ -27,6 +27,8 @@ python3.pkgs.buildPythonApplication rec {
     toml
   ];
 
+  pythonRelaxDeps = [ "black" ];
+
   pythonImportsCheck = [ "snakefmt" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
