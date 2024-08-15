From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pwntools: add pythonImportsCheck
Date: Thu, 15 Aug 2024 21:38:35 +0000
Message-ID: <334965.patch.a469859267f9@nixpkgs.nixlore.dev>
In-Reply-To: <334965@nixpkgs.nixlore.dev>
References: <334965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334965/commits/a469859267f9068125a1d81f54787ec65432d648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 8f3b7fc44043..390c65120854 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -87,6 +87,8 @@ buildPythonPackage rec {
     makeWrapper "${debugger}/bin/${debuggerName}" "$out/bin/pwntools-gdb"
   '';
 
+  pythonImportsCheck = [ "pwn" ];
+
   meta = with lib; {
     description = "CTF framework and exploit development library";
     homepage = "https://pwntools.com";
