From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Fri, 31 May 2024 22:27:52 +0000
Message-ID: <305509.rc1622997098@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1622997098
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -2,64 +2,76 @@
> [...]
> +      url = "https://github.com/PCSX2/pcsx2/commit/92b707db994f821bccc35d6eef67727ea3ab496b.patch";
> +      sha256 = "sha256-HWJ8KZAY/qBBotAJerZg6zi5QUHuTD51zKH1rAtZ3tc=";
> +    })
>    ];
>  
>    cmakeFlags = [
>      "-DDISABLE_ADVANCE_SIMD=ON"
>      "-DUSE_LINKED_FFMPEG=ON"

```suggestion
    (lib.cmakeBool "DISABLE_ADVANCE_SIMD"  true)
    (lib.cmakeBool "USE_LINKED_FFMPEG"  true)
```
