From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-ollama: fix `updateScript` eval
Date: Wed, 29 Jan 2025 06:21:41 +0000
Message-ID: <377693.patch.eabb90e6325b@nixpkgs.nixlore.dev>
In-Reply-To: <377693@nixpkgs.nixlore.dev>
References: <377693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377693/commits/eabb90e6325b803208fab190ee4039e6f2d91bee
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the update script fails as:

    error:

       error: function 'anonymous lambda' called with unexpected argument 'skipBulkUpdate'
       at pkgs/by-name/ni/nix-update/nix-update-script.nix:6:1:
            5|
            6| {
             | ^
            7|   attrPath ? null,
---
 pkgs/development/python-modules/langchain-ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index 22d33a192032..c12e871994b7 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -56,9 +56,9 @@ buildPythonPackage rec {
       "--version-regex"
       "langchain-ollama==(.*)"
     ];
-    # updates the wrong fetcher rev attribute
-    skipBulkUpdate = true;
   };
+  # updates the wrong fetcher rev attribute
+  passthru.skipBulkUpdate = true;
 
   meta = {
     changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-ollama==${version}";
