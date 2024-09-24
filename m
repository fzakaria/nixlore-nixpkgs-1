From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Tue, 24 Sep 2024 00:54:54 +0000
Message-ID: <328711.rc1772393157@nixpkgs.nixlore.dev>
In-Reply-To: <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev> <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#discussion_r1772393157
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -11,15 +11,36 @@
>  , ninja
>  , pkg-config
>  , python3
> +, python3Packages

The [eval failure](https://gist.github.com/GrahamcOfBorg/0ca2693b1cf51e60af10c3980a7b0b67) is because darwin bootstrap uses meson and doesn't override `python3Packages` ([but does python3](https://github.com/NixOS/nixpkgs/blob/3ed4da05f610b2af67fa50c56e214c7909b11893/pkgs/stdenv/darwin/default.nix#L625))

Either you use `python3.pkgs` or we do :arrow_down:  and maybe some additional inherits in the same file where python3 is inherited, but this is enough to not have the eval fail
```diff
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 588e3b03d92b..1c6e7d9eda0c 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -907,6 +907,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         # The bootstrap Python needs its own `pythonAttr` to make sure the override works properly.
         python3 = self.python3-bootstrap;
+        python3Packages = self.python3-bootstrap.pkgs;
         python3-bootstrap = super.python3.override {
           self = self.python3-bootstrap;
           pythonAttr = "python3-bootstrap";
```
