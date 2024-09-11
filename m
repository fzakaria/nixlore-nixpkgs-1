From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 16:12:04 +0000
Message-ID: <341146.rc1755107678@nixpkgs.nixlore.dev>
In-Reply-To: <341146.patch.b19131c8322b@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev> <341146.patch.b19131c8322b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#discussion_r1755107678
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -546,7 +546,6 @@ in
>  
>    neotest  = prev.neotest.overrideAttrs(oa: {
>      # A few tests fail for strange reasons on darwin
> -    doCheck = !stdenv.isDarwin;

it should probably be
```diff
-    # A few tests fail for strange reasons on darwin
-    doCheck = !stdenv.isDarwin;
+    doCheck = true;
```
because https://discourse.nixos.org/t/questions-about-docheck-and-checkinputs/21827
