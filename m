From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 15:53:02 +0000
Message-ID: <289684.rc1493793878@nixpkgs.nixlore.dev>
In-Reply-To: <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493793878
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -51,6 +90,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
>        hash = "sha256-a6yyG0RUsQJBBNxeJsTtQSBV2lxdzz1hnTob88O+SKg=";
>      })
> +    (fetchpatch {
> +      name = "build-from-git-without-internet";
> +      url = "https://github.com/kovidgoyal/calibre/commit/4b7c79f71821e9d13edff5d04249c5decf1093a0.patch";

IMO it's quite bad for auditability to list this patch file as inheriting from https://github.com/kovidgoyal/calibre instead of from your fork, since you're relying on github making any commit available from any fork here and as a result it looks superficially to someone who doesn't double check, that the commit was actually upstreamed (which it wasn't).

```suggestion
      url = "https://github.com/wrvsrx/calibre/commit/4b7c79f71821e9d13edff5d04249c5decf1093a0.patch";
```
