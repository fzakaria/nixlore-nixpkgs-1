From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-terminal: fix cross build
Date: Mon, 13 Jan 2025 23:01:08 +0000
Message-ID: <372957.r2548145888@nixpkgs.nixlore.dev>
In-Reply-To: <372957@nixpkgs.nixlore.dev>
References: <372957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372957#pullrequestreview-2548145888
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

cross build is blocked on nautilus, but after patching that then your PR builds fine & the result (native and cross) looks right.

```diff
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 3a1f30dfb909..4d24076ab4f2 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {

   mesonFlags = [
     "-Ddocs=true"
+    "-Dtests=none"
   ];

   preFixup = ''
```

`$ nix-build -A pkgsCross.aarch64-multiplatform.gnome-terminal`

i've been carrying an identical patch locally for a while now, so i'm fine merging as-is & fixing nautilus later.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
