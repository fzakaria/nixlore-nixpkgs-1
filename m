From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 13:40:55 +0000
Message-ID: <307880.rc1667369098@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667257944@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667257944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667369098
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
> @@ -0,0 +1,248 @@
> [...]
> +    dependencies : [libtapi, openssl, xar],
> +    include_directories : incdirs,
> +    install : true,
> +    link_args : [
> +        '-Wl,-exported_symbol,__mh_execute_header',
> +        '-Wl,-stack_size,0x10000000',
> +        '-Wl,-client_name,ld'
> +    ],

I’ll add comments explaining the source of the defines as well as the usage of `-DPRIVATE`, which is needed to use private libdispatch APIs. (While I normally do not like using private APIs, they became public in later releases.)

Regarding the listed configuration, which I believe is Xcode build settings not preprocessor definitions:

* [`GCC_SYMBOLS_PRIVATE_EXTERN`][1] exports symbols by default. Setting this to `YES` is the equivalent of `-fvisibility=hidden`. `NO` is the default for clang.
* `CLANG_ENABLE_OBJC_WEAK` is the equivalent of `-fobjc-weak`. It enables ARC-style weak references in Objective-C. ld64 does not contain any Objective-C code.
* [`GCC_INLINES_ARE_PRIVATE_EXTERN`][2] apparently makes non-inline copies of inlined functions be marked private extern. This is set to `NO`, which AFAIK is the default in clang.
* [`GCC_DYNAMIC_NO_PIC`][3] builds dynamic libraries as non-PIC. Darwin has been PIE by default since 10.7, and aarch64-darwin _only_ supports PIE.

  While the Xcode project suggests that PIE is disabled, the version of ld-classic shipped by Apple appears to be PIE on both platforms.

  ```shell
  $ nix run nixpkgs#file /Library/Developer/CommandLineTools/usr/bin/ld-classic
  /Library/Developer/CommandLineTools/usr/bin/ld-classic: Mach-O universal binary with 2 architectures:   [x86_64:\012- Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|BINDS_TO_WEAK|PIE>] [\012- arm64:\012- Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|BINDS_TO_WEAK|PIE>]
  ```
[1]: https://developer.apple.com/library/archive/documentation/DeveloperTools/Reference/XcodeBuildSettingRef/1-Build_Setting_Reference/build_setting_ref.html#//apple_ref/doc/uid/TP40003931-CH3-SW95
[2]: https://xs-labs.com/en/blog/2011/02/04/xcode-build-settings/
[3]: https://developer.apple.com/library/archive/documentation/DeveloperTools/Reference/XcodeBuildSettingRef/1-Build_Setting_Reference/build_setting_ref.html#https://developer.apple.com/library/archive/documentation/DeveloperTools/Reference/XcodeBuildSettingRef/1-Build_Setting_Reference/build_setting_ref.html#//apple_ref/doc/uid/TP40003931-CH3-SW95
