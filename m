From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xl2tpd: prefer 'install' over 'chmod/chown'
Date: Sun, 07 Apr 2024 17:00:12 +0000
Message-ID: <302388.patch.25e8a273af40@nixpkgs.nixlore.dev>
In-Reply-To: <302388@nixpkgs.nixlore.dev>
References: <302388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302388/commits/25e8a273af4099fdb8886b7b3ad554fb318ca9ed
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xl2tpd.nix | 21 ++++----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/xl2tpd.nix b/nixos/modules/services/networking/xl2tpd.nix
index 7d2595707612..c0a433ac25c9 100644
--- a/nixos/modules/services/networking/xl2tpd.nix
+++ b/nixos/modules/services/networking/xl2tpd.nix
@@ -104,31 +104,18 @@ with lib;
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
-        mkdir -p -m 700 /etc/xl2tpd
+        install -m 700 -d /etc/xl2tpd/ppp
 
-        pushd /etc/xl2tpd > /dev/null
-
-        mkdir -p -m 700 ppp
-
-        [ -f ppp/chap-secrets ] || cat > ppp/chap-secrets << EOF
+        [ -f /etc/xl2tpd/ppp/chap-secrets ] || install -m 600 -o root -g root /dev/stdin /etc/xl2tpd/ppp/chap-secrets <<EOF
         # Secrets for authentication using CHAP
         # client	server	secret		IP addresses
         #username	xl2tpd	password	*
         EOF
 
-        chown root:root ppp/chap-secrets
-        chmod 600 ppp/chap-secrets
-
         # The documentation says this file should be present but doesn't explain why and things work even if not there:
-        [ -f l2tp-secrets ] || (echo -n "* * "; ${pkgs.apg}/bin/apg -n 1 -m 32 -x 32 -a 1 -M LCN) > l2tp-secrets
-        chown root:root l2tp-secrets
-        chmod 600 l2tp-secrets
-
-        popd > /dev/null
+        [ -f /etc/xl2tpd/l2tp-secrets ] || install -m 600 -o root -g root <(echo -n "* * "; ${pkgs.apg}/bin/apg -n 1 -m 32 -x 32 -a 1 -M LCN) /etc/xl2tpd/l2tp-secrets
 
-        mkdir -p /run/xl2tpd
-        chown root:root /run/xl2tpd
-        chmod 700       /run/xl2tpd
+        install -m 701 -o root -g root -d /run/xl2tpd
       '';
 
       serviceConfig = {
