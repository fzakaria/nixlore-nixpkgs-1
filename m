From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Sat, 04 May 2024 22:19:30 +0000
Message-ID: <308253.c2094462239@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2094462239
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it will work with your latest change:

```
+    # Avoid failure on mac
+    # /tmp/nix-build-glm-1.0.1.drv-0/source/glm/detail/func_packing.inl:165:3: error: unsafe buffer access [-Werror,-Wunsafe-buffer-usage]
+    #             u.in[1] = detail::toFloat16(v.y);
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error")
```

Please revert it and apply this instead:

``` diff
diff --git i/pkgs/development/libraries/glm/default.nix w/pkgs/development/libraries/glm/default.nix
index c26540e842b4..3894db5ab9c8 100644
--- i/pkgs/development/libraries/glm/default.nix
+++ w/pkgs/development/libraries/glm/default.nix
@@ -19,8 +19,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") "-fno-ipa-modref";
+  env.NIX_CFLAGS_COMPILE =
+    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
+    if (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") then "-fno-ipa-modref"
+    # Fix compilation errors on darwin
+    else if (stdenv.cc.isClang) then "-Wno-error"
+    else "";
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" false)
```

I just built it on macOS.
