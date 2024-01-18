From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixops: update the PrettyTable package pin to accomodate the currently available version
Date: Thu, 18 Jan 2024 21:38:45 +0000
Message-ID: <281879.patch.2d21bedcd8c3@nixpkgs.nixlore.dev>
In-Reply-To: <281879@nixpkgs.nixlore.dev>
References: <281879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281879/commits/2d21bedcd8c3c56e5961f53c60b30b9fe72861e6
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nixops/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/nixops/unwrapped.nix b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
index e8cb998b52c7..de38fa5e6510 100644
--- a/pkgs/applications/networking/cluster/nixops/unwrapped.nix
+++ b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
@@ -25,6 +25,7 @@ buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace nixops/args.py --replace "@version@" "${version}-pre-${lib.substring 0 7 src.rev or "dirty"}"
+    substituteInPlace pyproject.toml --replace 'PrettyTable = "^0.7.2"' 'PrettyTable = "^3"'
   '';
 
   nativeBuildInputs = [
