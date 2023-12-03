From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 15:20:11 +0000
Message-ID: <271288.c1837514011@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837514011
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged in changes from @c4710n, who wanted to go ahead and wrap up the remaining work to remove `erlang` references given that remaining work was actually just reintroducing some code that was recently removed and adopting the new Erlang Compiler option in the `buildMix` helper as well.

They asked me to post the following after merging their changes:

----
This PR is trying to add funtionality for:
1. removing erlang references from multiple places:
   + mixRelease output
   + buildMix output
2. changing some comment lines as `echo` calls, which are useful when checking the build logs via `nix log`

---

We can take `plausible` as an example:

Before this PR:
```
$ nix build .#legacyPackages.x86_64-darwin.plausible

$ rg "/nix/store/.*/erlang" ./result --files-with-matches --binary
./result/lib/gettext-0.19.1/ebin/gettext_po_parser.beam
./result/lib/ex_cldr-2.36.0/ebin/plural_rules_lexer.beam
./result/lib/ex_cldr-2.36.0/ebin/plural_rules_parser.beam
./result/lib/ex_cldr_numbers-2.30.1/ebin/decimal_formats_lexer.beam
./result/lib/ex_cldr_numbers-2.30.1/ebin/rbnf_parser.beam
./result/lib/ex_cldr_numbers-2.30.1/ebin/rbnf_lexer.beam
./result/lib/ex_cldr_numbers-2.30.1/ebin/decimal_formats_parser.beam
./result/erts-13.2.2.4/bin/start
./result/lib/gen_smtp-1.2.0/ebin/smtp_rfc822_parse.beam

$ nix-store --query --requisites ./result
/nix/store/24shds1bq2gdm6m9i9n3qb2pi0kxln4j-pcre2-10.42
/nix/store/ig962y9d643hwwx9xqhdadc1lll8gvig-zlib-1.3
/nix/store/2sccymh6w6i6cvbg6bpk2yy71df7cx56-libpng-apng-1.6.40
/nix/store/4j38m9c97qzf7zhamm7i7gyrgbikcfhn-libiconv-50
/nix/store/pka340xbqzk4r46si0hjkadk00c69a18-libcxxabi-16.0.6
/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6
/nix/store/3gk0qbrp8ykyais7vh5l9ybdc21grpz5-gettext-0.21.1
/nix/store/5k6m1scwqdagb3ga1j4c9bwypcdwig1z-apple-framework-CoreBluetooth
/nix/store/5pc1dz9049nnrkxflr6n7aapszb2cmg6-apple-framework-IOBluetooth
/nix/store/pq9jk1hijyxl0vxngxq2qqwyx371yzym-apple-framework-SecurityFoundation
/nix/store/jw4g9a1g7radz49aqfrsjzr1bgkkjh7q-apple-framework-CoreWLAN
/nix/store/gfbznf4avqs1b8ibiham8kjfkqcj89rp-apple-framework-Accelerate
/nix/store/mkk3r6fsk6rci1q2vi8jlr1cih90zpyn-apple-lib-xpc
/nix/store/rc3jiihyhqild41fqch5sp2vywrk4q15-apple-framework-IOSurface
/nix/store/yxxsb6w1bcz81pd5p9j8f1nv8p5qgj12-apple-framework-SystemConfiguration
/nix/store/daj699si9b9cl878m00qyb6cpnbhlfbl-apple-framework-CoreGraphics
/nix/store/48520h73b51q05693g7wr0dp2h4qc0nc-apple-framework-ImageIO
/nix/store/6vjmi9dclz7msbvs25fn6907f35kj9nv-apple-framework-CoreFoundation
/nix/store/91fx0vm45w9bnq23jx3yhvvyhifi5y9h-apple-framework-DiskArbitration
/nix/store/ak03f5m80wflrc5dq8l2a8fv4nwa5j8n-apple-framework-CFNetwork
/nix/store/bh6q3ns50ja9h85fip1s7k9myhw10ljy-apple-framework-CoreAudio
/nix/store/c2naq83q66mr1n78hfaq5y8s79ggd8qx-apple-framework-OpenDirectory
/nix/store/lisf7jnwhps2lkys314mm23j8spf1iyf-apple-framework-CoreData
/nix/store/q12ypkrl9zdy844qj0fpi5p15xgzinv9-apple-framework-NetFS
/nix/store/lirsb8mk6547hp5p393njnyjaqwq555h-apple-framework-CoreServices
/nix/store/pa4fdvm1h1jxgzv4mf4msibbl98s7b21-apple-framework-CoreText
/nix/store/920kn7zscj2n74jv34z834fnmcrvrsf5-apple-framework-ApplicationServices
/nix/store/h0hh79siz4r7d2xiz8jiffrhhc5w55x2-apple-framework-OpenGL
/nix/store/4rihd0aclri5a857d2vkiy6rq0nq0hyv-apple-framework-CoreVideo
/nix/store/5abl3bvwhd404y8v2x8dxkq794szjsgg-apple-framework-Metal
/nix/store/7irx6kipzwz3a2052dbmdbsghi3qvirw-gmp-with-cxx-6.3.0
/nix/store/sn50gf3jdq1v2cxcznqpcdgvy7py42jm-objc4-709.1
/nix/store/9jvz3ah7s4rx59agsh67hbzlp0sr9mw2-apple-framework-Foundation
/nix/store/g74b4h5ggcba1kxvdcyhclssjqxy1hgr-apple-framework-OpenCL
/nix/store/mq9djrx461w8dnz5wbwmzrbjfn0vw97r-apple-framework-CoreImage
/nix/store/xyw10whvf35m2fb7wwz7yk3hrxjr387s-apple-framework-QuartzCore
/nix/store/kkbsd4wk9aqkhms3j8q6k2pa4m6i8bwj-apple-framework-Carbon
/nix/store/icdl8wvmn5x8aak5b675qnk93qcjxhwd-apple-framework-AGL
/nix/store/kf9r7xvbkir07d444sqm0wi65333awhi-expat-2.5.0
/nix/store/md5h0zmmrf80bdhmmfm6wj0abprqghj6-pcre2-10.42
/nix/store/iyv0safi1jwp685y4yvrcfjhg0745a0z-libdeflate-1.19
/nix/store/r195pxi80cy1nn56vfyr4zcbblbyk9n1-xz-5.4.4
/nix/store/xdcb3yziwgs3laiv2n086ba98w20all9-libtiff-4.6.0
/nix/store/85mmabv77ix7ig8nqlvwcv5whlm2gm15-wxwidgets-3.2.4
/nix/store/913xh1h9swbd4b7lhnl0501mx3f8ikn4-ncurses-6.4
/nix/store/f27mhm2kpk37mpj88f77j0y2ncgb95a7-gawk-5.2.2
/nix/store/i7ksfq6yclpykcisl39ysyqv540l59hd-libcxx-16.0.6-dev
/nix/store/lpzfs8kvdf7fs2j2fbc8a0r2zjjlygna-gnused-4.9
/nix/store/n5k43in732h89ay4wzfdz0nqss49ji7x-openssl-3.0.12
/nix/store/8f67d698c75p5sk53s5mp2z4skkdqyjq-erlang-25.3.2.7            <- erlang found
/nix/store/ccnn45f8fjs7dcj53jgw8jmaa2dq9nrm-gnugrep-3.11
/nix/store/vd0b59wk8x56i8kmwda8jl5h37wnixn2-coreutils-9.3
/nix/store/avhh0vj2wgksyp9zwj695ayjkchsngqp-plausible-2.0.0
```
After this PR:
```
$ nix build .#legacyPackages.x86_64-darwin.plausible

$ rg "/nix/store/.*/erlang" ./result --files-with-matches --binary
# nothing

$ nix-store --query --requisites ./result
/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15
/nix/store/24shds1bq2gdm6m9i9n3qb2pi0kxln4j-pcre2-10.42
/nix/store/4j38m9c97qzf7zhamm7i7gyrgbikcfhn-libiconv-50
/nix/store/pka340xbqzk4r46si0hjkadk00c69a18-libcxxabi-16.0.6
/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6
/nix/store/3gk0qbrp8ykyais7vh5l9ybdc21grpz5-gettext-0.21.1
/nix/store/7irx6kipzwz3a2052dbmdbsghi3qvirw-gmp-with-cxx-6.3.0
/nix/store/913xh1h9swbd4b7lhnl0501mx3f8ikn4-ncurses-6.4
/nix/store/ccnn45f8fjs7dcj53jgw8jmaa2dq9nrm-gnugrep-3.11
/nix/store/f27mhm2kpk37mpj88f77j0y2ncgb95a7-gawk-5.2.2
/nix/store/ig962y9d643hwwx9xqhdadc1lll8gvig-zlib-1.3
/nix/store/lpzfs8kvdf7fs2j2fbc8a0r2zjjlygna-gnused-4.9
/nix/store/n5k43in732h89ay4wzfdz0nqss49ji7x-openssl-3.0.12
/nix/store/vd0b59wk8x56i8kmwda8jl5h37wnixn2-coreutils-9.3
/nix/store/abr143mafih2l81q4zqbpdx7kcyl6f4j-plausible-2.0.0
# no erlang found
```
