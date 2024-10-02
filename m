From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/mihomo: implement check correctly, fix target value
Date: Wed, 02 Oct 2024 09:15:09 +0000
Message-ID: <345891.patch.93da11def196@nixpkgs.nixlore.dev>
In-Reply-To: <345891@nixpkgs.nixlore.dev>
References: <345891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345891/commits/93da11def19632826d95ee7b148f20bf6baccc00
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mihomo.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/mihomo.nix b/nixos/tests/mihomo.nix
index 472d10050f7f..a456facb4367 100644
--- a/nixos/tests/mihomo.nix
+++ b/nixos/tests/mihomo.nix
@@ -39,6 +39,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.fail("curl --fail --max-time 10 --proxy socks5://user:supervillain@localhost:7890 http://localhost")
 
     # Web UI
-    machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
+    result = machine.succeed("curl --fail http://localhost:9090")
+    target = '{"hello":"mihomo"}\n'
+    assert result == target, f"{result!r} != {target!r}"
   '';
 })
