From: "goproslowyo" <68455785+goproslowyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move cython to lib-agent's propagatedBuildInputs section
Date: Mon, 08 Jul 2024 21:46:36 +0000
Message-ID: <325654.patch.e8cf19dd4087@nixpkgs.nixlore.dev>
In-Reply-To: <325654@nixpkgs.nixlore.dev>
References: <325654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325654/commits/e8cf19dd40873b6618af6a10d316cf3bf852f75d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48831f1b3c478eb6bd47872e9af725e93fa42491)
---
 pkgs/tools/security/onlykey-agent/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
index bdbf881396e9..f37073d602da 100644
--- a/pkgs/tools/security/onlykey-agent/default.nix
+++ b/pkgs/tools/security/onlykey-agent/default.nix
@@ -26,6 +26,7 @@ let
     propagatedBuildInputs = oa.propagatedBuildInputs or [ ] ++ [
       bech32
       cryptography
+      cython
       docutils
       pycryptodome
       pynacl
@@ -52,7 +53,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools cython ];
+  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools ];
 
   # move the python library into the sitePackages.
   postInstall = ''
