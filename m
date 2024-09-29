From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cacert: ensure that NIX_SSL_CERT_FILE is readable before using it
Date: Sun, 29 Sep 2024 16:29:34 +0000
Message-ID: <345322.patch.b0ba60107cc7@nixpkgs.nixlore.dev>
In-Reply-To: <345322@nixpkgs.nixlore.dev>
References: <345322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345322/commits/b0ba60107cc77bf799e110c6886ab12f9c4330da
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following on from #303307, we check that `NIX_SSL_CERT_FILE` is readable
from the current environment before using it; otherwise we set it from
the cacert package as before.

We log a message if we're inheriting it, as well as if we're ignoring
it, to leave a breadcrumb for people wondering why their custom SSL cert
file isn't being used.

Fixes #345226.
---
 pkgs/data/misc/cacert/setup-hook.sh | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/cacert/setup-hook.sh b/pkgs/data/misc/cacert/setup-hook.sh
index 62361102648d..081ad93fa6fe 100644
--- a/pkgs/data/misc/cacert/setup-hook.sh
+++ b/pkgs/data/misc/cacert/setup-hook.sh
@@ -1,4 +1,14 @@
-export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-@out@/etc/ssl/certs/ca-bundle.crt}"
+if test -r "$NIX_SSL_CERT_FILE"; then
+  # Don't somehow log this more than once, or log if it's irrelevant
+  if [[ "$NIX_SSL_CERT_FILE" != "@out@/etc/ssl/certs/ca-bundle.crt" ]]; then
+    echo "cacert/setup-hook: inheriting existing NIX_SSL_CERT_FILE $NIX_SSL_CERT_FILE" >&2
+  fi
+else
+  if test -n "$NIX_SSL_CERT_FILE"; then
+    echo "cacert/setup-hook: NIX_SSL_CERT_FILE in environment $NIX_SSL_CERT_FILE cannot be read; overriding" >&2
+  fi
+  export NIX_SSL_CERT_FILE="@out@/etc/ssl/certs/ca-bundle.crt"
+fi
 
 # compatibility
 #  - openssl
