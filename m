From: "TheRealGramdalf" <79593869+TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: make `serverSettings.db_path` writeable
Date: Sun, 30 Jun 2024 23:22:37 +0000
Message-ID: <323676.patch.9c8d01c36473@nixpkgs.nixlore.dev>
In-Reply-To: <323676@nixpkgs.nixlore.dev>
References: <323676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323676/commits/9c8d01c364730cd7b8919e7712bedc35a8a6aeaf
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 1ab9dac48d47..623d78a7756e 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -111,7 +111,6 @@ in
           db_path = lib.mkOption {
             description = "Path to Kanidm database.";
             default = "/var/lib/kanidm/kanidm.db";
-            readOnly = true;
             type = lib.types.path;
           };
           tls_chain = lib.mkOption {
