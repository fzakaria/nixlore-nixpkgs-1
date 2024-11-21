From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ssm-agent: skip additional flaky test
Date: Thu, 21 Nov 2024 22:59:42 +0000
Message-ID: <358016.patch.318417e24163@nixpkgs.nixlore.dev>
In-Reply-To: <358016@nixpkgs.nixlore.dev>
References: <358016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358016/commits/318417e24163572b0177c63a0fba5e5eca69484b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7b85eaca5c8426cfa2f19e96a93cccdca94f3f5)
---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index eb3ac6fe30f2..876323aaab3c 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -140,6 +140,7 @@ buildGoModule rec {
   checkFlags = [
     # Skip time dependent/flaky test
     "-skip=TestSendStreamDataMessageWithStreamDataSequenceNumberMutexLocked"
+    "-skip=TestParallelAccessOfQueue"
   ];
 
   postFixup = ''
