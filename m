From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Fri, 31 May 2024 22:29:13 +0000
Message-ID: <305509.rc1622997611@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1622997611
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -2,64 +2,76 @@
> [...]
> +    })
>    ];
>  
>    cmakeFlags = [
>      "-DDISABLE_ADVANCE_SIMD=ON"
>      "-DUSE_LINKED_FFMPEG=ON"
> -    "-DPCSX2_GIT_REV=v${version}"
> +    "-DPCSX2_GIT_REV=v${finalAttrs.version}"

```suggestion
    (lib.cmakeFeature "PCSX2_GIT_REV" finalAttrs.src.rev)
```
