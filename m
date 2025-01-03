From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: add note in nix logging functions about not cluttering nix-shell
Date: Fri, 03 Jan 2025 23:09:38 +0000
Message-ID: <370742.patch.8aa11323bb3b@nixpkgs.nixlore.dev>
In-Reply-To: <370742@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742/commits/8aa11323bb3b50e0cafba21511fd8d91158cffb3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 3b99861009f6..4198f41aadde 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -60,6 +60,7 @@ getAllOutputNames() {
 # the hook name if the caller was an implicit hook), then directed to $NIX_LOG_FD, if it's set.
 nixLog() {
   # Return a value explicitly instead of the implicit return of the last command (result of the test).
+  # NOTE: By requiring NIX_LOG_FD be set, we avoid dumping logging inside of nix-shell.
   [[ -z ${NIX_LOG_FD-} ]] && return 0
 
   # Use the function name of the caller, unless it is _callImplicitHook, in which case use the name of the hook.
@@ -74,6 +75,7 @@ nixLog() {
 # NOTE: This function is only every meant to be called from the nix*Log family of functions.
 _nixLogWithLevel() {
   # Return a value explicitly instead of the implicit return of the last command (result of the test).
+  # NOTE: By requiring NIX_LOG_FD be set, we avoid dumping logging inside of nix-shell.
   [[ -z ${NIX_LOG_FD-} || ${NIX_DEBUG:-0} -lt ${1:?} ]] && return 0
 
   local logLevel
