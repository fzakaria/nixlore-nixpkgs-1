From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Mon, 14 Apr 2025 16:08:19 +0000
Message-ID: <398002.rc2042467563@nixpkgs.nixlore.dev>
In-Reply-To: <398002.patch.f9513f307b5e@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.patch.f9513f307b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2042467563
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd2netmd-gui/package.nix b/pkgs/by-name/cd/cd2netmd-gui/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +    # Fix CLI invocation of atracdenc to use absolute path
> +    substituteInPlace cxenc.h --replace-fail \
> +    'static constexpr const char* XENC_CLI = "toolchain/atracdenc.exe";' \
> +    'static constexpr const char* XENC_CLI = "${lib.getExe atracdenc}";'
> +    substituteInPlace cxenc.h --replace-fail \
> +    'static constexpr const char* XENC_CLI = "atracdenc";' \
> +    'static constexpr const char* XENC_CLI = "${lib.getExe atracdenc}";'

same should be applied to other uses of substituteInPlace
```suggestion
    substituteInPlace cxenc.h \
      --replace-fail \
        'static constexpr const char* XENC_CLI = "toolchain/atracdenc.exe";' \
        'static constexpr const char* XENC_CLI = "${lib.getExe atracdenc}";' \
      --replace-fail \
        'static constexpr const char* XENC_CLI = "atracdenc";' \
        'static constexpr const char* XENC_CLI = "${lib.getExe atracdenc}";'
```
