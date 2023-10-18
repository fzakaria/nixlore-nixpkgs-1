From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-full depends on bootstrap openssl
Date: Wed, 18 Oct 2023 08:51:23 +0000
Message-ID: <261781.c1767986480@nixpkgs.nixlore.dev>
In-Reply-To: <261781@nixpkgs.nixlore.dev>
References: <261781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261781#issuecomment-1767986480
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hacky(?) workaround is:

```
   coreutils =  callPackage ../tools/misc/coreutils { };
-  coreutils-full = coreutils.override { minimal = false; };
+  coreutils-full = coreutils.override { minimal = false;
+                                        # XXX prevent bootstrap openssl to leak into the closure
+                                        inherit openssl; };
```
