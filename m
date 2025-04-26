From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cacert: avoid using unreadable inherited certificate bundle
Date: Sat, 26 Apr 2025 04:33:02 +0000
Message-ID: <401942.patch.d3900130913d@nixpkgs.nixlore.dev>
In-Reply-To: <401942@nixpkgs.nixlore.dev>
References: <401942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401942/commits/d3900130913dbbc1d36e81ace76f881e3e399137
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cacert/setup-hook.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/cacert/setup-hook.sh b/pkgs/by-name/ca/cacert/setup-hook.sh
index 62361102648d..c6093579f8c8 100644
--- a/pkgs/by-name/ca/cacert/setup-hook.sh
+++ b/pkgs/by-name/ca/cacert/setup-hook.sh
@@ -1,4 +1,10 @@
 export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-@out@/etc/ssl/certs/ca-bundle.crt}"
+if test ! -r "$NIX_SSL_CERT_FILE"; then
+  # If we inherited an unreadable cert file path, just use the bundled one
+  # TODO: This is just a workaround, the proper solution should be made on the Nix side
+  #       Issue: https://github.com/NixOS/nix/issues/12698
+  export NIX_SSL_CERT_FILE="@out@/etc/ssl/certs/ca-bundle.crt"
+fi
 
 # compatibility
 #  - openssl
