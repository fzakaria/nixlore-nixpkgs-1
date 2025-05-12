From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval: properly kill mem stats job on exit
Date: Mon, 12 May 2025 00:31:42 +0000
Message-ID: <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
In-Reply-To: <406307@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307/commits/8d49a2fb2196945c20380e60307c6b62a6801a28
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, the eval derivations would never actually complete
on any platform other than sandboxed Linux because the mem stats job
would never be terminated. For reasons I don't know, the Linux sandbox
somehow results in Bash terminating the job on its own. On every other
platform (and when the Linux sandbox is disabled), we have to do it
correctly and kill it manually.
---
 ci/eval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 4f0b3d7fdb4b..3ae8751fb9d6 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -209,6 +209,8 @@ let
           done
         ) &
 
+        trap "kill %%" EXIT
+
         seq_end=$(( chunkCount - 1 ))
 
         ${lib.optionalString quickTest ''
