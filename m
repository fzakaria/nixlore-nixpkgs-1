From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-alertmanager: fix shellcheck when it is enabled
Date: Fri, 07 Mar 2025 19:40:23 +0000
Message-ID: <388000.patch.2dc0f3639001@nixpkgs.nixlore.dev>
In-Reply-To: <388000@nixpkgs.nixlore.dev>
References: <388000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388000/commits/2dc0f3639001eea1ba3a4af1d03059d005b8726a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/matrix-alertmanager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
index 89ff4dfb2324..6d588a1c78cd 100644
--- a/nixos/modules/services/matrix/matrix-alertmanager.nix
+++ b/nixos/modules/services/matrix/matrix-alertmanager.nix
@@ -116,7 +116,9 @@ in
       };
 
       script = ''
+        # shellcheck disable=SC2155
         export APP_ALERTMANAGER_SECRET=$(cat "''${CREDENTIALS_DIRECTORY}/secret")
+        # shellcheck disable=SC2155
         export MATRIX_TOKEN=$(cat "''${CREDENTIALS_DIRECTORY}/token")
         exec ${lib.getExe cfg.package}
       '';
