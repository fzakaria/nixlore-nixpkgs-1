From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] onionshare: fix on darwin
Date: Thu, 28 Nov 2024 16:19:51 +0000
Message-ID: <359885.patch.665fcc80ea74@nixpkgs.nixlore.dev>
In-Reply-To: <359885@nixpkgs.nixlore.dev>
References: <359885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359885/commits/665fcc80ea742d2ce5b2873362d22c49b8d3dcb0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionshare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index 888509a59ad9..fc8ba2673dcc 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -117,6 +117,8 @@ python3Packages.buildPythonApplication rec {
       "test_receive_mode_webhook"
     ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Securely and anonymously send and receive files";
     longDescription = ''
