From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-ffmpeg: fix build
Date: Sat, 02 Nov 2024 18:18:50 +0000
Message-ID: <353168.rc1826631614@nixpkgs.nixlore.dev>
In-Reply-To: <353168.patch.c08c70353918@nixpkgs.nixlore.dev>
References: <353168@nixpkgs.nixlore.dev> <353168.patch.c08c70353918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353168#discussion_r1826631614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -16,28 +16,34 @@ in
> [...]
> 
> -  postPatch = ''
> -    for file in $(cat debian/patches/series); do
> -      patch -p1 < debian/patches/$file
> -    done
> +    patches = [
> +      # in libxeve.c there was a difference from upstream that broke the build
> +      ./xeve-fix.patch

```suggestion
      (fetchpatch2 {
        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/3e6c7948626f19c46c1a630c788ea6bbd9e7fbcb";
        hash = "";
      })
```
