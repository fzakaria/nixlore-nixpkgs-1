From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: set sysconfdir to /etc
Date: Sat, 23 Mar 2024 23:46:40 +0000
Message-ID: <298490.patch.3552a479ac94@nixpkgs.nixlore.dev>
In-Reply-To: <298490@nixpkgs.nixlore.dev>
References: <298490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298490/commits/3552a479ac947797c2ac751dec056935d8abfa6d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows mailutils to be configured through
`environment.etc."mailutils.conf"`.

I could not figure out how to use `/etc/mail.rc` to set:

```
address {
  email-domain "foo.lol";
}
```

(cherry picked from commit 1b0e9a9afea0ffbe539e53c76891735d52cef0d9)
---
 pkgs/tools/networking/mailutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index 2fa7f78f4937..884bb9cdd6ab 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   configureFlags = [
+    "--sysconfdir=/etc"
     "--with-gssapi"
     "--with-gsasl"
     "--with-mysql"
