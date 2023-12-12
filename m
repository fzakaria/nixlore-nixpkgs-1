From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: set sysconfdir to /etc
Date: Tue, 12 Dec 2023 02:41:26 +0000
Message-ID: <273697.patch.1b0e9a9afea0@nixpkgs.nixlore.dev>
In-Reply-To: <273697@nixpkgs.nixlore.dev>
References: <273697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273697/commits/1b0e9a9afea0ffbe539e53c76891735d52cef0d9
X-GitHub-Login: lopter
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
