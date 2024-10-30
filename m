From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Wed, 30 Oct 2024 04:56:30 +0000
Message-ID: <352129.rc1821874766@nixpkgs.nixlore.dev>
In-Reply-To: <352129.rc1821857519@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.rc1821857519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1821874766
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -553,7 +539,7 @@ install_man('man/strings.1')
>  strip = executable(
>      f'@target_prefix@strip',
>      c_args : ['-DTRIE_SUPPORT'],
> -    dependencies : [libcodedirectory, libprunetrie],
> +    dependencies : [libcxx, libcodedirectory, libprunetrie],

Yeah, so it turns out that the Xcode build system is even more baroque than you can imagine; there’s [another file](https://github.com/apple-oss-distributions/cctools/blob/7a5450708479bbff61527d5e0c32a3f7b7e4c1d0/xcode/strip.xcconfig).
