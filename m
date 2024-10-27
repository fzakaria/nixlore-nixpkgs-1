From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: add --arg, --argstr
Date: Sun, 27 Oct 2024 13:26:54 +0000
Message-ID: <351661.patch.00409d13552d@nixpkgs.nixlore.dev>
In-Reply-To: <351661@nixpkgs.nixlore.dev>
References: <351661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351661/commits/00409d13552d9b82d366c50bdd1cb4eae48132c7
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 1ab5c8346f33..d0f2e53f585c 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -189,6 +189,16 @@ while [ "$#" -gt 0 ]; do
       --json)
         json=1
         ;;
+      --arg)
+        j="$1"; shift 1
+        k="$1"; shift 1
+        extraBuildFlags+=("--arg" "$j" "$k")
+        ;;
+      --argstr)
+        j="$1"; shift 1
+        k="$1"; shift 1
+        extraBuildFlags+=("--argstr" "$j" "$k")
+        ;;
       *)
         log "$0: unknown option \`$i'"
         exit 1
