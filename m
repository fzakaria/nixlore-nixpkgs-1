From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: set NIX_REMOTE=daemon always
Date: Sat, 28 Dec 2024 00:06:49 +0000
Message-ID: <368676.patch.30f35be4300f@nixpkgs.nixlore.dev>
In-Reply-To: <368676@nixpkgs.nixlore.dev>
References: <368676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368676/commits/30f35be4300f940ab8b134129d8fa023d90dfadd
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 864b20c25221..805e127c3e16 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -8,6 +8,7 @@ set -o pipefail
 shopt -s inherit_errexit
 
 export PATH=@path@:$PATH
+export NIX_REMOTE=daemon
 
 showSyntax() {
     exec man nixos-rebuild
