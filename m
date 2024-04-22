From: "koralowiec" <36413794+koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-firewall-tool: skip ip6tables when IPv6 is disabled
Date: Mon, 22 Apr 2024 17:52:16 +0000
Message-ID: <306068.patch.ce99f58a4dad@nixpkgs.nixlore.dev>
In-Reply-To: <306068@nixpkgs.nixlore.dev>
References: <306068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306068/commits/ce99f58a4dadfda9eb3455bf7c91fb1c412abf1f
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
index 17e7ce8a724c..5bcf3da1138e 100755
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
@@ -4,8 +4,10 @@ set -euo pipefail
 
 ip46tables() {
   iptables -w "$@"
-  ip6tables -w "$@"
 
+  if [[ $(< /sys/module/ipv6/parameters/disable) != "1" ]]; then
+    ip6tables -w "$@"
+  fi
 }
 
 show_help() {
