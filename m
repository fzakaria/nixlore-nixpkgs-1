From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/stalwart-mail: wait for port 80
Date: Sun, 01 Jun 2025 16:05:51 +0000
Message-ID: <412970.patch.3e5e0d6746fd@nixpkgs.nixlore.dev>
In-Reply-To: <412970@nixpkgs.nixlore.dev>
References: <412970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412970/commits/3e5e0d6746fd9a5f0983512d3125e46391ae0967
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #411265 and #412054 were merged at the same time, the test ended
up not waiting for port 80 after the service restart.
---
 nixos/tests/stalwart/stalwart-mail.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/stalwart/stalwart-mail.nix b/nixos/tests/stalwart/stalwart-mail.nix
index f7b733f7f658..6466e648d626 100644
--- a/nixos/tests/stalwart/stalwart-mail.nix
+++ b/nixos/tests/stalwart/stalwart-mail.nix
@@ -68,6 +68,7 @@ in
       main.succeed("systemctl restart stalwart-mail.service")
       main.wait_for_open_port(587)
       main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
 
       main.succeed("test-imap-read")
 
