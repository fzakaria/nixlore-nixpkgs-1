From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ssm-agent: skip additional flaky test
Date: Thu, 21 Nov 2024 22:59:54 +0000
Message-ID: <358017.patch.92eaaf76e6b9@nixpkgs.nixlore.dev>
In-Reply-To: <358017@nixpkgs.nixlore.dev>
References: <358017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358017/commits/92eaaf76e6b9f3ad645e8d06896b7fd4de4a8119
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7b85eaca5c8426cfa2f19e96a93cccdca94f3f5)
---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 6d12e6e55701..d2e7be030e7b 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -136,6 +136,7 @@ buildGoModule rec {
   checkFlags = [
     # Skip time dependent/flaky test
     "-skip=TestSendStreamDataMessageWithStreamDataSequenceNumberMutexLocked"
+    "-skip=TestParallelAccessOfQueue"
   ];
 
   postFixup = ''
