From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: fail on unsuccessful substitution instead of warn
Date: Mon, 02 Sep 2024 13:40:39 +0000
Message-ID: <339010.patch.26ba28ed1d71@nixpkgs.nixlore.dev>
In-Reply-To: <339010@nixpkgs.nixlore.dev>
References: <339010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339010/commits/26ba28ed1d7126641c6e953bd9516fef0207bb10
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index 3bbb466eaae4..8c456874899b 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -48,11 +48,11 @@ buildGoModule rec {
     installShellCompletion completion/{bash,fish,zsh}/*
 
     substituteInPlace $out/share/bash-completion/completions/task.bash \
-      --replace-warn 'complete -F _task task' 'complete -F _task task go-task'
+      --replace-fail 'complete -F _task task' 'complete -F _task task go-task'
     substituteInPlace $out/share/fish/vendor_completions.d/task.fish \
-      --replace-warn 'complete -c $GO_TASK_PROGNAME' 'complete -c $GO_TASK_PROGNAME -c go-task'
+      --replace-fail 'complete -c $GO_TASK_PROGNAME' 'complete -c $GO_TASK_PROGNAME -c go-task'
     substituteInPlace $out/share/zsh/site-functions/_task \
-      --replace-warn '#compdef task' '#compdef task go-task'
+      --replace-fail '#compdef task' '#compdef task go-task'
   '';
 
   passthru.tests = {
