From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Wed, 23 Jul 2025 11:44:20 +0000
Message-ID: <417132.c3107417642@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3107417642
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch solved the issue, mainly the `|| true` part:
```
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 8941c134f6fc..6d4dcad62f01 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1189,7 +1189,7 @@ dumpVars() {
         umask 0077

         # Dump all environment variables to the env-vars file
-        export 2>/dev/null > "$NIX_BUILD_TOP/env-vars"
+        export 2>/dev/null >| "$NIX_BUILD_TOP/env-vars" || true

         # Restore original umask
         umask "$old_umask"
```

So seems somehow export is failing and that wreaks havoc.
