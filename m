From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python313Packages.atopile: fix posthog telemery initialization
Date: Wed, 26 Mar 2025 01:31:23 +0000
Message-ID: <393261.patch.1c8f95a6459e@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/1c8f95a6459e36ce0bb214f4ef95f7fac670dd16
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index a2cff63f3037..c7aba8d9a238 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -120,6 +120,11 @@ buildPythonPackage rec {
     "psutil"
   ];
 
+  postPatch = ''
+    substituteInPlace src/atopile/telemetry.py \
+      --replace-fail "api_key=" "project_api_key="
+  '';
+
   pythonImportsCheck = [ "atopile" ];
 
   preCheck = ''
