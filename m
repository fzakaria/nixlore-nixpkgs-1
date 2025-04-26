From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/k3s: add default hash for autoDeployCharts module
Date: Sat, 26 Apr 2025 11:38:19 +0000
Message-ID: <402005.patch.4baad06ecf87@nixpkgs.nixlore.dev>
In-Reply-To: <402005@nixpkgs.nixlore.dev>
References: <402005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402005/commits/4baad06ecf87fea0dee679beadfb7a05d8d61f00
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 4911d7871412..fe73c178d491 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -190,6 +190,7 @@ let
         hash = lib.mkOption {
           type = lib.types.str;
           example = "sha256-ej+vpPNdiOoXsaj1jyRpWLisJgWo8EqX+Z5VbpSjsPA=";
+          default = "";
           description = ''
             The hash of the packaged Helm chart. Only has an effect if `package` is not set.
             The Helm chart is fetched during build time and placed as a `.tgz` archive on the
