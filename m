From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Thu, 18 Jan 2024 16:17:44 +0000
Message-ID: <281605.rc1457683147@nixpkgs.nixlore.dev>
In-Reply-To: <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1457683147
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -302,11 +302,6 @@ in
>  
>  assert lib.elem ffmpegVariant [ "headless" "small" "full" ];
>  
> -/*
> - *  Licensing dependencies
> - */
> -assert withGPLv3 -> withGPL;
> -assert withUnfree -> withGPL && withGPLv3;

Oh, this was actually wrong. It should probably be re-instated as

```Nix
assert !(withUnfree && withGPL);
```

as these are mutually exclusive.
