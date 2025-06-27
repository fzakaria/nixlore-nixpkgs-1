From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.5.1 -> 2025.6.0
Date: Fri, 27 Jun 2025 13:47:10 +0000
Message-ID: <420516.c3013149004@nixpkgs.nixlore.dev>
In-Reply-To: <420516@nixpkgs.nixlore.dev>
References: <420516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420516#issuecomment-3013149004
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also a good enough solution for the package-lock patch:
```patch
diff --git a/package-lock.json b/package-lock.json
index 5df63a79dd..3e28aeaaa9 100644
--- a/package-lock.json
+++ b/package-lock.json
@@ -237,23 +237,6 @@
         "bw": "build/bw.js"
       }
     },
-    "apps/cli/node_modules/open": {
-      "version": "8.4.2",
-      "resolved": "https://registry.npmjs.org/open/-/open-8.4.2.tgz",
-      "integrity": "sha512-7x81NCL719oNbsq/3mh+hVrAWmFuEYUqrq/Iw3kUzH8ReypT9QQ0BLoJS7/G9k6N81XjW4qHWtjWwe/9eLy1EQ==",
-      "license": "MIT",
-      "dependencies": {
-        "define-lazy-prop": "^2.0.0",
-        "is-docker": "^2.1.1",
-        "is-wsl": "^2.2.0"
-      },
-      "engines": {
-        "node": ">=12"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/sindresorhus"
-      }
-    },
     "apps/desktop": {
       "name": "@bitwarden/desktop",
       "version": "2025.6.0",
```

open@8.4.2 isn't even mentioned in apps/cli anymore, so why is it here?
I have no idea...
There are some packages that depend on open@8.4.2, but those put it in their own sub-node_modules directory.
