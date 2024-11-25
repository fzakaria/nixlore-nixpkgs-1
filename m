From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix compatibility with zlib-ng
Date: Mon, 25 Nov 2024 15:58:30 +0000
Message-ID: <358812.c2498412424@nixpkgs.nixlore.dev>
In-Reply-To: <358812@nixpkgs.nixlore.dev>
References: <358812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358812#issuecomment-2498412424
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fix:
```diff
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 12c3e2ed6302..c576031da8ea 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -156,7 +156,7 @@ stdenv.mkDerivation {
       '';
     })
     ./nix-skip-check-logs-path.patch
-  ] ++ lib.optionals (lib.elem pname ["nginx" "angie"]) [
+  ] ++ lib.optionals (lib.elem pname [ "angie" "angieQuic" "nginx" "nginxQuic" ]) [
     # https://github.com/NixOS/nixpkgs/issues/357522
     # https://github.com/zlib-ng/patches/blob/5a036c0a00120c75ee573b27f4f44ade80d82ff2/nginx/README.md
     (fetchpatch {

```
