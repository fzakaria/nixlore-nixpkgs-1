From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.80.115 -> 1.80.120
Date: Thu, 10 Jul 2025 03:20:25 +0000
Message-ID: <423842.c3055199832@nixpkgs.nixlore.dev>
In-Reply-To: <423842@nixpkgs.nixlore.dev>
References: <423842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423842#issuecomment-3055199832
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange , not sure if you are interested in reviewing these or not while Matteo is occupied. If not, let me know.

Not really interested, no, but I can give simple version bumps a quick look and merge them, for, let's say, 2-4 weeks, temporarily.

---

Automatic review requests for Brave by CI appear to be broken for quite some time.
Consider applying the following diff to get them to work again. This is a limitation in the CI job itself, as that mostly copied over the limitations from our previous ofborg-based review requests.

```diff
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index a743bfbe0f8b..42722fe8c7db 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -80,7 +80,7 @@
   version,
   hash,
   url,
-}:
+}@args:
 
 let
   inherit (lib)
@@ -316,3 +316,11 @@ stdenv.mkDerivation {
     mainProgram = "brave";
   };
 }
+# Hack to make some of the builtins.unsafeGetAttrPos (version and pname) in
+# ci/eval/compare/maintainers.nix resolve to ./package.nix and not just ./make-brave.nix.
+# This fixes CI review requests when a PR touches ./package.nix but not ./make-brave.nix,
+# e.g. for a simple version bump (hashes are in ./package.nix).
+// builtins.removeAttrs args [
+  "url"
+  "hash"
+]
```

Also note that @nasirhm is no longer part of the `@NixOS/nixpkgs-maintainers`, which prevents him from being review requested in the first place. Considering the lack of activity since early 2021[^1], you might be better off removing him from `brave.meta.maintainers`.

[^1]: https://github.com/NixOS/nixpkgs/issues?q=author%3Anasirhm%20OR%20commenter%3Anasirhm
