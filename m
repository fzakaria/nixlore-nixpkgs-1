From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krr: fix version name
Date: Thu, 07 Mar 2024 12:38:32 +0000
Message-ID: <294042.patch.272b8c9bfd72@nixpkgs.nixlore.dev>
In-Reply-To: <294042@nixpkgs.nixlore.dev>
References: <294042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294042/commits/272b8c9bfd724243a4ead28c929555ef87616922
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
index d48fe1b2d480..f919f8c0d226 100644
--- a/pkgs/by-name/kr/krr/package.nix
+++ b/pkgs/by-name/kr/krr/package.nix
@@ -18,7 +18,11 @@ python3.pkgs.buildPythonPackage rec {
   };
 
   postPatch = ''
+    substituteInPlace robusta_krr/__init__.py \
+      --replace-warn '1.7.0-dev' '${version}'
+
     substituteInPlace pyproject.toml \
+      --replace-warn '1.7.0-dev' '${version}' \
       --replace-fail 'aiostream = "^0.4.5"' 'aiostream = "*"' \
       --replace-fail 'kubernetes = "^26.1.0"' 'kubernetes = "*"' \
       --replace-fail 'pydantic = "1.10.7"' 'pydantic = "*"' \
