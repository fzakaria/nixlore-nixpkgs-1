From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Tue, 28 Nov 2023 13:54:19 +0000
Message-ID: <270429.c1829893242@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#issuecomment-1829893242
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is at line 349 of ffmpeg/generic.nix. The substitution should be removed.
> 
> ```
>     '' + lib.optionalString withVulkan ''
>     # FIXME: horrible hack, remove for next release
>     substituteInPlace libavutil/hwcontext_vulkan.c \
>       --replace VK_EXT_VIDEO_DECODE VK_KHR_VIDEO_DECODE
>   '';
> ```
> 
> Furthermore, at line 355, in the patches section, there's an unneeded patch that should be removed as well.
> 
> ```
>     ++ (lib.optional (lib.versionAtLeast version "6" && lib.versionOlder version "6.1")
>       { # this can be removed post 6.1
>         name = "fix_aacps_tablegen";
>         url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/814178f92647be2411516bbb82f48532373d2554";
>         hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
>       }
> ```

Removed the first part. As jellyfin-ffmpeg is using version 6.0.1, the patch is needed. They are going to wait until 7.0 to update, so it will only be needed until next ffmpeg's release.
