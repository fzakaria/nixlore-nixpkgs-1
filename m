From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.aiohttp-jinja2: allow networking on darwin
Date: Fri, 21 Feb 2025 21:39:29 +0000
Message-ID: <384050.patch.f7e880ae1717@nixpkgs.nixlore.dev>
In-Reply-To: <384050@nixpkgs.nixlore.dev>
References: <384050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384050/commits/f7e880ae171743fbbf2aebd65384445f5408de35
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-jinja2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-jinja2/default.nix b/pkgs/development/python-modules/aiohttp-jinja2/default.nix
index 580db1e840dd..080e154ef496 100644
--- a/pkgs/development/python-modules/aiohttp-jinja2/default.nix
+++ b/pkgs/development/python-modules/aiohttp-jinja2/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   postPatch = ''
     substituteInPlace pytest.ini \
       --replace-fail "--cov=aiohttp_jinja2/ --cov=tests/ --cov-report term" ""
