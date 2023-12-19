From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 18:09:44 +0000
Message-ID: <275377.c1863256803@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1863256803
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
substituteStream(): WARNING: pattern '"-C", "link-arg=-fuse-ld=lld"' doesn't match anything in file '.cargo/config.toml'
```

Since upstream introduced a newline:
https://github.com/denoland/deno/commit/393abed3873d83019feb5bcebb10a6929133862a

---

Replacing
```patch
diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index a19f69038e78..cdf8cf8dc5d2 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     # upstream uses lld on aarch64-darwin for faster builds
     # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
-    substituteInPlace .cargo/config.toml --replace '"-C", "link-arg=-fuse-ld=lld"' ""
+    sed -i .cargo/config.toml -e 's/-fuse-ld=lld //'
   '';

   # uses zlib-ng but can't dynamically link yet
```

fixes the build for me.
