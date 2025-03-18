From: "Preston Pan" <ret2pop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/services/networking/ircd-hybrid: fix bug in which fails to substitute iproute2
Date: Tue, 18 Mar 2025 01:54:37 +0000
Message-ID: <390833.patch.949fc1138ce0@nixpkgs.nixlore.dev>
In-Reply-To: <390833@nixpkgs.nixlore.dev>
References: <390833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390833/commits/949fc1138ce0b75b7a0985120f8e7cf6179a9e52
X-GitHub-Login: ret2pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ircd-hybrid/control.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ircd-hybrid/control.in b/nixos/modules/services/networking/ircd-hybrid/control.in
index 312dfaada329..13299bf897cc 100644
--- a/nixos/modules/services/networking/ircd-hybrid/control.in
+++ b/nixos/modules/services/networking/ircd-hybrid/control.in
@@ -6,7 +6,7 @@ export PATH=@coreutils@/bin
 if test "$1" = "start"; then
 	if ! @procps@/bin/pgrep ircd; then
 	if @ipv6Enabled@; then 
-		while ! @iproute@/sbin/ip addr | 
+		while ! @iproute2@/sbin/ip addr | 
 			@gnugrep@/bin/grep inet6 | 
 			@gnugrep@/bin/grep global; do
 			sleep 1;
