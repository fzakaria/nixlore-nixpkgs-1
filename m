From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] nixos/tests: fix rss2email flakiness
Date: Mon, 22 Jan 2024 05:30:19 +0000
Message-ID: <282795.patch.d3a0349992e9@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/d3a0349992e94189911a9d148863c3696e7c8c7d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flakiness might have been exposed by
https://github.com/NixOS/nixpkgs/pull/258680 but it definitely was buggy
before, since rss2email finishes its job and exits, which means the unit
would be considered stopped if it completed. It's not (and shouldn't be)
a oneshot service, so we need to use a different method to detect its
completion state.
---
 nixos/tests/rss2email.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/rss2email.nix b/nixos/tests/rss2email.nix
index 60b27b95fabe..1c4fc4201c09 100644
--- a/nixos/tests/rss2email.nix
+++ b/nixos/tests/rss2email.nix
@@ -60,7 +60,8 @@ import ./make-test-python.nix {
     server.wait_for_unit("opensmtpd")
     server.wait_for_unit("dovecot2")
     server.wait_for_unit("nginx")
-    server.wait_for_unit("rss2email")
+    # rss2email finishes its work and then exits, so it may not still be running; thus we just wait till it exits success.
+    server.wait_until_succeeds("systemctl show rss2email.service | grep Result=success")
 
     server.wait_until_succeeds("check-mail-landed >&2")
   '';
