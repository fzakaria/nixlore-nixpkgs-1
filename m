From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Tue, 15 Apr 2025 15:43:01 +0000
Message-ID: <398002.rc2044944197@nixpkgs.nixlore.dev>
In-Reply-To: <398002.patch.f9513f307b5e@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.patch.f9513f307b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2044944197
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd2netmd-gui/package.nix b/pkgs/by-name/cd/cd2netmd-gui/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    # Fix CLI invocation of ffmpeg to use absolute path
> +    substituteInPlace cffmpeg.h \
> +      --replace-fail \
> +        'static constexpr const char* FFMPEG_CLI = "toolchain/ffmpeg.exe";' \
> +        'static constexpr const char* FFMPEG_CLI = "${lib.getExe ffmpeg}";'
> +    substituteInPlace cffmpeg.h \
> +      --replace-fail \

multiple replace fails can be used for one substituteInPlace
```suggestion
    substituteInPlace cffmpeg.h \
      --replace-fail \
        'static constexpr const char* FFMPEG_CLI = "toolchain/ffmpeg.exe";' \
        'static constexpr const char* FFMPEG_CLI = "${lib.getExe ffmpeg}";' \
      --replace-fail \
```
