From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: fix installing extensions externally
Date: Tue, 07 May 2024 00:16:16 +0000
Message-ID: <309672.patch.1c44ccf3a7e3@nixpkgs.nixlore.dev>
In-Reply-To: <309672@nixpkgs.nixlore.dev>
References: <309672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309672/commits/1c44ccf3a7e3de0e0b0b4bfd3fc0772addb17169
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those of us not using the new azure-cli-extensions mechanism to
manage extensions, it is not possible to install or update extensions
unless pip is on the PYTHONPATH.

This used to be the case by default, but a relatively recent change to
either Python packaging (likely
6c85fff302615c62bf4f632bca661bc48298b0a3, as identified in other issues)
or construction of the PYTHONPATH in this package
aacf05daec3141ce2bb34fd7c021a86401ac8c51 removed it.
---
 pkgs/tools/admin/azure-cli/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
index c42ee7dcc971..5b025e5c3b26 100644
--- a/pkgs/tools/admin/azure-cli/default.nix
+++ b/pkgs/tools/admin/azure-cli/default.nix
@@ -229,6 +229,10 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage rec {
     wcwidth
     websocket-client
     xmltodict
+  ] ++ lib.optionals (!withImmutableConfig) [
+    # pip is required to install extensions locally, but it's not needed if
+    # we're using the default immutable configuration.
+    pip
   ];
 
   postInstall = ''
