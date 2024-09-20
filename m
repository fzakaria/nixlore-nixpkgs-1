From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-instrumentation: Share journal config with stage 1
Date: Fri, 20 Sep 2024 17:09:29 +0000
Message-ID: <343305.patch.35a96094b18e@nixpkgs.nixlore.dev>
In-Reply-To: <343305@nixpkgs.nixlore.dev>
References: <343305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343305/commits/35a96094b18e1c80acff3f4c47d3df26534fff25
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6aba98aefdc3c6aa22913a042f7519447a684372 introduced a change to
`journald.conf` that should have been replicated for stage 1. Without
it, we don't see journal output in test logs after `journald` starts
in stage 1
---
 nixos/modules/testing/test-instrumentation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 0f551dcbd63b..5d1a294c158a 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -89,8 +89,7 @@ in
       {
         contents."/etc/systemd/journald.conf".text = ''
           [Journal]
-          ForwardToConsole=yes
-          MaxLevelConsole=debug
+          ${config.services.journald.extraConfig}
         '';
 
         extraConfig = config.systemd.extraConfig;
