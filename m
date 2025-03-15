From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] emacs.pkgs.el-easydraw: ignore compilation error
Date: Sat, 15 Mar 2025 15:01:21 +0000
Message-ID: <390155.patch.257cd421d7e8@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/257cd421d7e8ad384f5093093ac1107ce3e4682d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 30 bug: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=76573.

https://hydra.nix-community.org/build/4122119
---
 .../elisp-packages/manual-packages/el-easydraw/package.nix     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
index 84fe465e4451..9dc122565472 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -21,6 +21,9 @@ melpaBuild {
 
   files = ''(:defaults "msg")'';
 
+  # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=76573
+  ignoreCompilationError = true;
+
   passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
