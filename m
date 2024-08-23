From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcalcli: enable tests
Date: Fri, 23 Aug 2024 22:43:47 +0000
Message-ID: <336883.patch.02f40d422cef@nixpkgs.nixlore.dev>
In-Reply-To: <336883@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883/commits/02f40d422cef71c7699bae5ac3c06fc6bdeb0a87
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests were added in 4.0.0 and should have been enabled in #55597.
---
 pkgs/applications/misc/gcalcli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
index bdd8feb9cb2d..759d4983921e 100644
--- a/pkgs/applications/misc/gcalcli/default.nix
+++ b/pkgs/applications/misc/gcalcli/default.nix
@@ -37,8 +37,7 @@ buildPythonApplication rec {
     libnotify
   ];
 
-  # There are no tests as of 4.0.0a4
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "CLI for Google Calendar";
