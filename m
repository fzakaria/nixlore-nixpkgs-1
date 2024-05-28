From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Tue, 28 May 2024 10:01:32 +0000
Message-ID: <314863.c2134824308@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#issuecomment-2134824308
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The  `Error: File not found: ./lua-resty-hmac-ffi-0.06-1.rockspec` is due to the rockspec file not being in the root of the repo. Can work around that with an override
```nix
  lua-resty-hmac-ffi = prev.lua-resty-hmac-ffi.overrideAttrs (oa: {
    postConfigure = ''
      rockspecFilename=rockspec/''${rockspecFilename}
    '';
  });
```
I tried to add a patch to remove the vendored dependency
```diff
From 60733110bc506fff2989371ad6db46d470b34f4a Mon Sep 17 00:00:00 2001
From: sveitser <sveitser@gmail.com>
Date: Tue, 28 May 2024 11:51:31 +0200
Subject: [PATCH] patch rockspec

---
 lua-resty-jwt-dev-0.rockspec | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lua-resty-jwt-dev-0.rockspec b/lua-resty-jwt-dev-0.rockspec
index 89f80b0..97968e4 100644
--- a/lua-resty-jwt-dev-0.rockspec
+++ b/lua-resty-jwt-dev-0.rockspec
@@ -17,14 +17,14 @@ description = {
 }
 dependencies = {
   'lua >= 5.1',
-  'lua-resty-openssl >= 0.6.8'
+  'lua-resty-openssl >= 0.6.8',
+  'lua-resty-hmac >= '0.06-1'
 }
 build = {
   type = 'builtin',
   modules = {
     ['resty.jwt'] = 'lib/resty/jwt.lua',
     ['resty.evp'] = 'lib/resty/evp.lua',
-    ['resty.jwt-validators'] = 'lib/resty/jwt-validators.lua',
-    ['resty.hmac'] = 'third-party/lua-resty-hmac/lib/resty/hmac.lua'
+    ['resty.jwt-validators'] = 'lib/resty/jwt-validators.lua'
   }
 }
--
2.44.1
```
And apply it with
```nix
  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs (_: {
    patches = [ ./resty-jwt.patch ];
    postConfigure = ''
      cat ''${rockspecFilename}
    '';
  });
```
The patch applies fine but the rockspec file is unchanged.
