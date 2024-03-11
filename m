From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 11 Mar 2024 17:43:07 +0000
Message-ID: <290808.c1989057668@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1989057668
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invoking clang by itself shows an environment where the the Apple Frameworks seem to be configured correctly.
```
$ nix-shell -A corretto11  --system x86_64-darwin --pure --command "clang -Xlinker -v"
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/apsgmz95l6l36z7irdnvvb6l0gjc2rcg-zulu-ca-jdk-11.0.22/lib
	/nix/store/pwr22740f2pv36q5g28l1gjdg1bw43zm-python3-3.11.7/lib
	/nix/store/dvb8a6g3vmzcckmdjgbcnkw7vpy5df0h-gmp-with-cxx-6.3.0/lib
	/nix/store/sxjpax8c20gvnphwxdn61wrlvk5np61z-cups-2.4.7-lib/lib
	/nix/store/j00fvbc23iccxf0x0925dkpp8zg4gzw1-objc4-709.1/lib
	/nix/store/vj3mzjyppyjqpqs6k0v9hyr80abmp1ay-libcxx-16.0.6/lib
	/nix/store/jgzbk5v82s2da4fqd4pjnphpb0c9r351-libcxxabi-16.0.6/lib
	/nix/store/4zx1dv50bbj63z5nrh3wjhz22np1f862-compiler-rt-libc-16.0.6/lib
	/nix/store/apsgmz95l6l36z7irdnvvb6l0gjc2rcg-zulu-ca-jdk-11.0.22/lib
	/nix/store/pwr22740f2pv36q5g28l1gjdg1bw43zm-python3-3.11.7/lib
	/nix/store/dvb8a6g3vmzcckmdjgbcnkw7vpy5df0h-gmp-with-cxx-6.3.0/lib
	/nix/store/sxjpax8c20gvnphwxdn61wrlvk5np61z-cups-2.4.7-lib/lib
	/nix/store/j00fvbc23iccxf0x0925dkpp8zg4gzw1-objc4-709.1/lib
	/nix/store/vj3mzjyppyjqpqs6k0v9hyr80abmp1ay-libcxx-16.0.6/lib
	/nix/store/jgzbk5v82s2da4fqd4pjnphpb0c9r351-libcxxabi-16.0.6/lib
	/nix/store/4zx1dv50bbj63z5nrh3wjhz22np1f862-compiler-rt-libc-16.0.6/lib
	/nix/store/bj09naxfr523dj1a9namyy39x6ql94cj-Libsystem-1238.60.2/lib
	/nix/store/9bi45sw4fpambgnkakixzl19lpv3ywnz-clang-16.0.6-lib/lib
	/nix/store/vj3mzjyppyjqpqs6k0v9hyr80abmp1ay-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/vd60gxr6sqqmrpajzdx8aly6fha951p9-apple-framework-Foundation/Library/Frameworks
	/nix/store/ns33cjy120wm6l5g27hsgg0iyc4cb0ds-apple-framework-ApplicationServices/Library/Frameworks
	/nix/store/gjxdxkifj9yvhy2zpivyfncg6sbsqmkk-apple-framework-CoreGraphics/Library/Frameworks
	/nix/store/ndmvnxcs6419g1wg1k3gxsafad6rm9n3-apple-framework-Accelerate/Library/Frameworks
	/nix/store/1qal72q8f2cw9rw0napbhxs42zkkg8fm-apple-framework-CoreWLAN/Library/Frameworks
	/nix/store/dkc1wn6xwr3hlfcg44yzplyadwr2yyqi-apple-framework-SecurityFoundation/Library/Frameworks
	/nix/store/h0ac3963fhasj1548kj902sp4a6kkbgy-apple-framework-IOBluetooth/Library/Frameworks
	/nix/store/wnbbgmcchk2b00l43j6lz16bywvmm0s6-apple-framework-CoreBluetooth/Library/Frameworks
	/nix/store/4cbvfzh59s46vim2r3br406fq6kz7wvz-apple-framework-IOKit/Library/Frameworks
	/nix/store/7psg1jx4i0827rxjhlg3544873dvdfix-apple-framework-IOSurface/Library/Frameworks
	/nix/store/45c3f7l13n6y90yrmhrgi0bmgbsqzg5v-apple-framework-SystemConfiguration/Library/Frameworks
	/nix/store/flyjwndm79znl4dwnf47cwip8744wwwd-apple-framework-Security/Library/Frameworks
	/nix/store/j74y27x0rd9xip9kp5skrqc8458my284-apple-framework-CoreServices/Library/Frameworks
	/nix/store/qcnl8j4j6k5vb7zgxqkihpb5sg799yp5-apple-framework-CFNetwork/Library/Frameworks
	/nix/store/z0ga4hppjr5gw91q7zglapmxwfaf8k6c-apple-framework-CoreAudio/Library/Frameworks
	/nix/store/3xyj7fx38bgnldiryvp55l923d9dv7m0-apple-framework-CoreData/Library/Frameworks
	/nix/store/35arz20x269wb9fzx4gfmf8h5m5c61pw-apple-framework-CoreFoundation/Library/Frameworks
	/nix/store/cg2jgvmahpv5a3ivv2ml8gigyyv2bimk-apple-framework-DiskArbitration/Library/Frameworks
	/nix/store/xdzz642ahnrwwvl5iv0gagvp3xh6l659-apple-framework-NetFS/Library/Frameworks
	/nix/store/8172wja2zd6pksnm985dr5pabblbnpgv-apple-framework-OpenDirectory/Library/Frameworks
	/nix/store/k6i6nbr2ffbx90mvrh2cswwxsia6zwxs-apple-framework-ServiceManagement/Library/Frameworks
	/nix/store/pqp8vp0r5jkbiqdpvcpx8i7hzw5sw8qz-apple-framework-CoreText/Library/Frameworks
	/nix/store/sckf64vhasnwpq5yciwv8l2pd9dlap83-apple-framework-ImageIO/Library/Frameworks
	/nix/store/a55b69y2gdzkd4i4cnjx6agyq0p2bsav-apple-framework-CoreFoundation/Library/Frameworks
	/nix/store/vd60gxr6sqqmrpajzdx8aly6fha951p9-apple-framework-Foundation/Library/Frameworks
	/nix/store/ns33cjy120wm6l5g27hsgg0iyc4cb0ds-apple-framework-ApplicationServices/Library/Frameworks
	/nix/store/gjxdxkifj9yvhy2zpivyfncg6sbsqmkk-apple-framework-CoreGraphics/Library/Frameworks
	/nix/store/ndmvnxcs6419g1wg1k3gxsafad6rm9n3-apple-framework-Accelerate/Library/Frameworks
	/nix/store/1qal72q8f2cw9rw0napbhxs42zkkg8fm-apple-framework-CoreWLAN/Library/Frameworks
	/nix/store/dkc1wn6xwr3hlfcg44yzplyadwr2yyqi-apple-framework-SecurityFoundation/Library/Frameworks
	/nix/store/h0ac3963fhasj1548kj902sp4a6kkbgy-apple-framework-IOBluetooth/Library/Frameworks
	/nix/store/wnbbgmcchk2b00l43j6lz16bywvmm0s6-apple-framework-CoreBluetooth/Library/Frameworks
	/nix/store/4cbvfzh59s46vim2r3br406fq6kz7wvz-apple-framework-IOKit/Library/Frameworks
	/nix/store/7psg1jx4i0827rxjhlg3544873dvdfix-apple-framework-IOSurface/Library/Frameworks
	/nix/store/45c3f7l13n6y90yrmhrgi0bmgbsqzg5v-apple-framework-SystemConfiguration/Library/Frameworks
	/nix/store/flyjwndm79znl4dwnf47cwip8744wwwd-apple-framework-Security/Library/Frameworks
	/nix/store/j74y27x0rd9xip9kp5skrqc8458my284-apple-framework-CoreServices/Library/Frameworks
	/nix/store/qcnl8j4j6k5vb7zgxqkihpb5sg799yp5-apple-framework-CFNetwork/Library/Frameworks
	/nix/store/z0ga4hppjr5gw91q7zglapmxwfaf8k6c-apple-framework-CoreAudio/Library/Frameworks
	/nix/store/3xyj7fx38bgnldiryvp55l923d9dv7m0-apple-framework-CoreData/Library/Frameworks
	/nix/store/35arz20x269wb9fzx4gfmf8h5m5c61pw-apple-framework-CoreFoundation/Library/Frameworks
	/nix/store/cg2jgvmahpv5a3ivv2ml8gigyyv2bimk-apple-framework-DiskArbitration/Library/Frameworks
	/nix/store/xdzz642ahnrwwvl5iv0gagvp3xh6l659-apple-framework-NetFS/Library/Frameworks
	/nix/store/8172wja2zd6pksnm985dr5pabblbnpgv-apple-framework-OpenDirectory/Library/Frameworks
	/nix/store/k6i6nbr2ffbx90mvrh2cswwxsia6zwxs-apple-framework-ServiceManagement/Library/Frameworks
	/nix/store/pqp8vp0r5jkbiqdpvcpx8i7hzw5sw8qz-apple-framework-CoreText/Library/Frameworks
	/nix/store/sckf64vhasnwpq5yciwv8l2pd9dlap83-apple-framework-ImageIO/Library/Frameworks
	/nix/store/a55b69y2gdzkd4i4cnjx6agyq0p2bsav-apple-framework-CoreFoundation/Library/Frameworks
Undefined symbols for architecture x86_64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture x86_64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
