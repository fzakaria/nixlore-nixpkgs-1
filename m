From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: avoid running dotnet fetch-deps script twice
Date: Tue, 11 Mar 2025 15:09:13 +0000
Message-ID: <388989.c2714694451@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989#issuecomment-2714694451
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it just needs NIXPKGS_ALLOW_INSECURE=1, right?

It helps but there is another issue: looks like it doesn't find dotnet
full log
```console
nixpkgs ❯ bump avalonia

Going to be running update for following packages:
 - Avalonia-11.0.11


Running update for:
Enqueuing group of 1 packages
 - Avalonia-11.0.11: UPDATING ...
 - Avalonia-11.0.11: ERROR

--- SHOWING ERROR LOG FOR Avalonia-11.0.11 ----------------------

warning: unknown experimental feature 'repl-flake'
warning: unknown experimental feature 'repl-flake'
warning: unknown experimental feature 'repl-flake'
warning: unknown experimental feature 'repl-flake'
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/src/Avalonia.DesignerSupport/Remote/HtmlTransport/webapp/package-lock.json
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/tests/Avalonia.DesignerSupport.Tests/Remote/HtmlTransport/webapp/package-lock.json
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/src/Browser/Avalonia.Browser/webapp/package-lock.json
warning: unknown experimental feature 'repl-flake'
this derivation will be built:
  /nix/store/wqdpvr8ra3b9qrxalk7vjh6472dhpmgb-Avalonia-11.2.5-fetch-deps.drv
building '/nix/store/wqdpvr8ra3b9qrxalk7vjh6472dhpmgb-Avalonia-11.2.5-fetch-deps.drv'...
fetching dependencies for Avalonia-11.2.5
warning: unknown experimental feature 'repl-flake'
these 50 derivations will be built:
  /nix/store/ryj1z9chpl5ikvj92w9f4cigv2b6d4cw-dotnet-sdk-7.0.120.drv
  /nix/store/xaszggipmsyaf7wjaiwbag146z1x75a9-dotnet-sdk-setup-hook.sh.drv
  /nix/store/7nv2z0zfy4ckiqm4x3arvvr1q08hk1qv-dotnet-sdk-wrapped-7.0.120.drv
  /nix/store/2xvw9zgc4afrbgkzn8l4dbi7nafyn55k-dotnet-runtime-6.0.36.drv
  /nix/store/7y441gvwmp4366l0jzjhwbs1lbjimja6-dotnet-runtime-wrapped-6.0.36.drv
  /nix/store/a6ww4b5lz128s4llff7b4nvg4kxjabdl-dotnet-combined.drv
  /nix/store/057ba1c7lyhy9prrj0mmb82fnmg9m80f-dotnet-wrapped-combined.drv
  /nix/store/0b6yj90hykn8xs9dfb1d74m798k18ndr-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20.drv
  /nix/store/0nb9q12vzs1g63x4fnfrz4jk92fhz7cd-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20.drv
  /nix/store/0zk4nmksi5dhmjy13bsyzfpcdbxrmm97-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20.drv
  /nix/store/135xsk3cbvm61038nlc5r82b6f2a8fmz-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20.drv
  /nix/store/279b6qsqgpyvnk4m9w788d0jlc1f9gmd-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv
  /nix/store/29rcpcr6pp19pkyn2vdwxc0qdf00nl9f-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv
  /nix/store/2l3331n45j0r3ngz8mv7ips59lnpv5va-Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv
  /nix/store/2r9b7ikrnd73dnkl8p7g4z45m5wc832n-Microsoft.NETCore.App.Ref-7.0.20.drv
  /nix/store/35sl4fxgn6fr55ciw4k4agzxl0rkhrag-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20.drv
  /nix/store/3s20d8brizjipryrz5mf2zd3w2f87bjh-Microsoft.NETCore.DotNetHostResolver-7.0.20.drv
  /nix/store/5zq1c98n1qpdpri5k196755qy57v6ajs-Microsoft.AspNetCore.App.Ref-7.0.20.drv
  /nix/store/66hvhs8g6xqs6n9dgbcdqyq55sg3mkhm-Microsoft.NETCore.App.Host.linux-arm64-7.0.20.drv
  /nix/store/6db58rgbqn61wqgv79f579s47wvhf7lq-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20.drv
  /nix/store/6pph42s9phkx7xyz3g47w8i52b66vb2v-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20.drv
  /nix/store/9fg5pqxq55grg8rqw0haawdfvm0gzkwj-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20.drv
  /nix/store/9m6iy7lk06h9b80wgwja67pwgjsxbcn1-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv
  /nix/store/ajrv4a76mz3dqfjdrwnb4hz1vldp5x5k-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv
  /nix/store/as6yyhgw3n7wh1ygzpf3z05ra3nx6nqn-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv
  /nix/store/bvv33vydc19q3d67hwr36lmrx9x37p5f-Microsoft.NETCore.App.Host.osx-arm64-7.0.20.drv
  /nix/store/dd7dra9k4lqv2mwi7s5g7qd16f1z1h0y-Microsoft.NETCore.App.Host.osx-x64-7.0.20.drv
  /nix/store/dxf9sm2887ww1b3xv7dswi2icx4ilvqi-npm-deps.drv
  /nix/store/gi2yi3j2hknrmhflrihncjvgfzzwq3ag-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20.drv
  /nix/store/grf122855qxl30aj5dsh51cf5jbknhyl-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv
  /nix/store/j1pjpn7j6xa962wfy99bqd2sx3ggzgl0-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20.drv
  /nix/store/j92if0fqsm805n2sc30ng1pyghahp5lp-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv
  /nix/store/kpyzpw5xb5p2vawxxy2hgnkqqxrv6kv6-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20.drv
  /nix/store/l3hq5hq2y2m5w6hq9ch2s47s27hxzyws-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20.drv
  /nix/store/lllhn9xyynq6zjj19sysx5jbvaq22dkb-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv
  /nix/store/mffknf168gg80nv4v7334gddrxjfa4pi-Microsoft.NETCore.DotNetAppHost-7.0.20.drv
  /nix/store/n2ynb95jhhriad5jj70s95i78rl94jfa-Microsoft.NETCore.App.Host.linux-x64-7.0.20.drv
  /nix/store/na6gv56jnwncg9nsx0hmhwf8mss1slz8-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv
  /nix/store/nc1dp1pqn7rfqr2xz47769b682xdk147-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv
  /nix/store/qvjlnkmpif31dykipd0rhwq8z17c6ac0-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20.drv
  /nix/store/r07zwm752gz8s8snwwid5abg3cj1qcjy-fonts.conf.drv
  /nix/store/rjk3kz4f4m460fj9x3w3rj26a8s8qg3m-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20.drv
  /nix/store/sc7xldi2b0m29w5ppc1454vrjywm1bp7-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20.drv
  /nix/store/x2mkja9ydmpz8bhhzj5k78jnn593jfgf-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20.drv
  /nix/store/x8y0xngf5dbgphlxy1bq7va6pbzsg41q-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20.drv
  /nix/store/yjv2zdhxf1bkwrk5240dyr9jq5w6fdnj-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv
  /nix/store/yq678hcpsnv4frrp1qw4kmqvziz74zyd-Microsoft.NETCore.DotNetHost-7.0.20.drv
  /nix/store/yw4nd2r1wkqjb5h4q1mjxvqnm9x52249-Microsoft.DotNet.ILCompiler-7.0.20.drv
  /nix/store/z5myg5nd9nf0l18m4hqjb41isdl2bgfs-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20.drv
  /nix/store/z7l12z3d5282880kknr8qsjn5d8kwl7m-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv
these 55 paths will be fetched (692.98 MiB download, 1148.51 MiB unpacked):
  /nix/store/mn91sxkk8iavadzv9hh9n5xaqp8y8cpx-Microsoft.AspNetCore.App.Ref.7.0.20.nupkg
  /nix/store/nvw17c8s0vbnl4y05y8ml66qbdljbmjj-Microsoft.AspNetCore.App.Runtime.linux-arm64.7.0.20.nupkg
  /nix/store/v31x0r8i5ylm8g8k82akjgi0k8xdcsg7-Microsoft.AspNetCore.App.Runtime.linux-x64.7.0.20.nupkg
  /nix/store/sh7kh0lg27bbalzpnvxka257h7pa3jmw-Microsoft.AspNetCore.App.Runtime.osx-arm64.7.0.20.nupkg
  /nix/store/x7zvrvlalzia1vg4ygpcg1i8jni9y3z1-Microsoft.AspNetCore.App.Runtime.osx-x64.7.0.20.nupkg
  /nix/store/j3p2pads59kar59rhrhissajf5klz55s-Microsoft.DotNet.ILCompiler.7.0.20.nupkg
  /nix/store/jlq5wn3mzdlwnmyz3hrn101iv2mjdi54-Microsoft.NETCore.App.Crossgen2.linux-x64.7.0.20.nupkg
  /nix/store/iivdfr63cch0mry4kw68wcf712x0hp64-Microsoft.NETCore.App.Host.linux-arm64.7.0.20.nupkg
  /nix/store/s2dj27wcs4yqbmwahm7nafc9p3a510h5-Microsoft.NETCore.App.Host.linux-x64.7.0.20.nupkg
  /nix/store/k8zj8z8g3hiznk8vp736zfl8rszpnl6c-Microsoft.NETCore.App.Host.osx-arm64.7.0.20.nupkg
  /nix/store/ia5dcqfxdrdm24lzmchgm0xhjc8n48j8-Microsoft.NETCore.App.Host.osx-x64.7.0.20.nupkg
  /nix/store/526jbljg8in3vz7fgcjwiibyv91gx6z6-Microsoft.NETCore.App.Ref.7.0.20.nupkg
  /nix/store/m6r46jvm4zg3bvc6riajm4pjd1x0pf9n-Microsoft.NETCore.App.Runtime.Mono.linux-arm64.7.0.20.nupkg
  /nix/store/k12xxg66gchw58ycnyx1aymg5bx61yzx-Microsoft.NETCore.App.Runtime.Mono.linux-x64.7.0.20.nupkg
  /nix/store/r8xyncpy3700rdb3jbp2axzhgqw9masq-Microsoft.NETCore.App.Runtime.Mono.osx-arm64.7.0.20.nupkg
  /nix/store/kjmjxwb80h5xansrr33r21wajgb3invv-Microsoft.NETCore.App.Runtime.Mono.osx-x64.7.0.20.nupkg
  /nix/store/yv0qx7a9dvy6qarm7xc0ppan1w0bh4cc-Microsoft.NETCore.App.Runtime.linux-arm64.7.0.20.nupkg
  /nix/store/n9kyiiv2da7b1gvs8ndbv7i93pfagacb-Microsoft.NETCore.App.Runtime.linux-x64.7.0.20.nupkg
  /nix/store/xvzyw6kxxlawzip0i3z3ch4amwxfa4hw-Microsoft.NETCore.App.Runtime.osx-arm64.7.0.20.nupkg
  /nix/store/kg7rgg5hnkgdvd490ndmwmj96mk3g934-Microsoft.NETCore.App.Runtime.osx-x64.7.0.20.nupkg
  /nix/store/wq6kicgn1b9js8yjf21sann5bip9pffs-Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg
  /nix/store/wjn1ia9h0wqy1s6azwydpirf922mjyvq-Microsoft.NETCore.DotNetHost.7.0.20.nupkg
  /nix/store/jjnphanjy00n88ml7isbs3a22572g688-Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg
  /nix/store/9vwr7vypj1r73gyajs0cp43l5mw0qzlk-Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg
  /nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14
  /nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook
  /nix/store/6a3lvclyawmmx1pbv0z3cpgwrhdjz254-dotnet-runtime-6.0.36-linux-x64.tar.gz
  /nix/store/32wzc4jcvdicvvq5zj54zsbppsvhfq79-dotnet-sdk-7.0.120-linux-x64.tar.gz
  /nix/store/w5nm5a762x3j7kmld2qr04iafmy3lsmg-fonts.conf
  /nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin
  /nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev
  /nix/store/53239j61g45jfn22w1kx281hzx7mz9ih-nodejs-22.14.0-source
  /nix/store/7lw06kaw0fqqs7vlmbvyk0yn7jwnx87s-npm-config-hook
  /nix/store/b9yxg3imzxx7aynjx94ja1kcf060y35v-npm-deps
  /nix/store/zls7d942qlz0rp0ackfqvn5pgihw7kyv-npm-deps
  /nix/store/c4mdr955x02k9g2w0yc9z9knli210c6w-python3-3.12.9-env
  /nix/store/m3kz3hrch1gh3l4ysw4nv3hjz5pqrhcd-python3.12-pyelftools-0.31
  /nix/store/hzavk6j40wy6z1klnhk1sxgaz8yf4y4m-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg
  /nix/store/b1shk6d8xpar2fzfnfdyvc9vsyj64755-runtime.linux-arm64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg
  /nix/store/mzks33n5in9l9knz1fpa3xgcxrg1vkln-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg
  /nix/store/2jk3ihakigy3gy8kx2dwllqh721g1r03-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg
  /nix/store/j9nn4hssj0sx05mszczi5c8vqz4lwasl-runtime.linux-x64.Microsoft.DotNet.ILCompiler.7.0.20.nupkg
  /nix/store/96xfr6dfx57ir22pj259j3lzby014hwl-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg
  /nix/store/ahw5ib9q3fzi321jzi137wjasrwb71c0-runtime.linux-x64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg
  /nix/store/hbha37v40mpdyyz6nkxkkn8fymibsk0v-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg
  /nix/store/arrphvkbplzgdhwba6f6rrmxvrix84fk-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg
  /nix/store/xx5sasxixfg0j8jb9l9j2drzdhkazv1m-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg
  /nix/store/zq8lb30849brhaq4lmj5za4nnrb942vk-runtime.osx-arm64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg
  /nix/store/qmndg584wp5smfww5fcm538fbjfimhwi-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg
  /nix/store/gr04j0ap2vmlsgr9gw71xrz30dhp030l-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg
  /nix/store/am0jxlsz7rxvdz2a8bbz7qm719c9cjgn-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg
  /nix/store/nk78h2zz1lz99yxyzwwys4mi3am9mn1m-runtime.osx-x64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg
  /nix/store/87gjn4qfbgpswqzv3q2i72xd51diknqf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg
  /nix/store/f51m6819x147jcjsfz5i8r3qzi7ggs8d-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg
  /nix/store/4bfip6j593p008310fa7if6f2rjzii22-source
copying path '/nix/store/b9yxg3imzxx7aynjx94ja1kcf060y35v-npm-deps' from 'https://cache.nixos.org'...
copying path '/nix/store/zls7d942qlz0rp0ackfqvn5pgihw7kyv-npm-deps' from 'https://cache.nixos.org'...
copying path '/nix/store/4bfip6j593p008310fa7if6f2rjzii22-source' from 'https://cache.nixos.org'...
copying path '/nix/store/53239j61g45jfn22w1kx281hzx7mz9ih-nodejs-22.14.0-source' from 'https://cache.nixos.org'...
copying path '/nix/store/mn91sxkk8iavadzv9hh9n5xaqp8y8cpx-Microsoft.AspNetCore.App.Ref.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/nvw17c8s0vbnl4y05y8ml66qbdljbmjj-Microsoft.AspNetCore.App.Runtime.linux-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/sh7kh0lg27bbalzpnvxka257h7pa3jmw-Microsoft.AspNetCore.App.Runtime.osx-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/v31x0r8i5ylm8g8k82akjgi0k8xdcsg7-Microsoft.AspNetCore.App.Runtime.linux-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/j3p2pads59kar59rhrhissajf5klz55s-Microsoft.DotNet.ILCompiler.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/jlq5wn3mzdlwnmyz3hrn101iv2mjdi54-Microsoft.NETCore.App.Crossgen2.linux-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/iivdfr63cch0mry4kw68wcf712x0hp64-Microsoft.NETCore.App.Host.linux-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/k8zj8z8g3hiznk8vp736zfl8rszpnl6c-Microsoft.NETCore.App.Host.osx-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/ia5dcqfxdrdm24lzmchgm0xhjc8n48j8-Microsoft.NETCore.App.Host.osx-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/x7zvrvlalzia1vg4ygpcg1i8jni9y3z1-Microsoft.AspNetCore.App.Runtime.osx-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/s2dj27wcs4yqbmwahm7nafc9p3a510h5-Microsoft.NETCore.App.Host.linux-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/526jbljg8in3vz7fgcjwiibyv91gx6z6-Microsoft.NETCore.App.Ref.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/dxf9sm2887ww1b3xv7dswi2icx4ilvqi-npm-deps.drv'...
building '/nix/store/xaszggipmsyaf7wjaiwbag146z1x75a9-dotnet-sdk-setup-hook.sh.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/src/Browser/Avalonia.Browser/webapp
source root is webapp
Running phase: patchPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: configurePhase
no configure script, doing nothing
no configure script, doing nothing
Running phase: buildPhase
Running phase: buildPhase
Running phase: checkPhase
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0pz7nbn9sc00fs89dcqcg5d1vgckq5mn-dotnet-sdk-setup-hook.sh
checking for references to /build/ in /nix/store/0pz7nbn9sc00fs89dcqcg5d1vgckq5mn-dotnet-sdk-setup-hook.sh...
patching script interpreter paths in /nix/store/0pz7nbn9sc00fs89dcqcg5d1vgckq5mn-dotnet-sdk-setup-hook.sh
copying path '/nix/store/m6r46jvm4zg3bvc6riajm4pjd1x0pf9n-Microsoft.NETCore.App.Runtime.Mono.linux-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/yw4nd2r1wkqjb5h4q1mjxvqnm9x52249-Microsoft.DotNet.ILCompiler-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.dotnet.ilcompiler/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/40frl003rykh4mk5sakl4nv56vb4mi9x-Microsoft.DotNet.ILCompiler-7.0.20
checking for references to /build/ in /nix/store/40frl003rykh4mk5sakl4nv56vb4mi9x-Microsoft.DotNet.ILCompiler-7.0.20...
patching script interpreter paths in /nix/store/40frl003rykh4mk5sakl4nv56vb4mi9x-Microsoft.DotNet.ILCompiler-7.0.20
Normalized /nix/store/40frl003rykh4mk5sakl4nv56vb4mi9x-Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/source/microsoft.dotnet.ilcompiler/7.0.20/microsoft.dotnet.ilcompiler.7.0.20.nupkg
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/lawlfm5d3bk7g95k007ng2kh7lsmwqpq-npm-deps
checking for references to /build/ in /nix/store/lawlfm5d3bk7g95k007ng2kh7lsmwqpq-npm-deps...
patching script interpreter paths in /nix/store/lawlfm5d3bk7g95k007ng2kh7lsmwqpq-npm-deps
copying path '/nix/store/k12xxg66gchw58ycnyx1aymg5bx61yzx-Microsoft.NETCore.App.Runtime.Mono.linux-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/5zq1c98n1qpdpri5k196755qy57v6ajs-Microsoft.AspNetCore.App.Ref-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.aspnetcore.app.ref/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/xg6z614dhh8ay86561fallshrzqvmpla-Microsoft.AspNetCore.App.Ref-7.0.20
checking for references to /build/ in /nix/store/xg6z614dhh8ay86561fallshrzqvmpla-Microsoft.AspNetCore.App.Ref-7.0.20...
patching script interpreter paths in /nix/store/xg6z614dhh8ay86561fallshrzqvmpla-Microsoft.AspNetCore.App.Ref-7.0.20
Normalized /nix/store/xg6z614dhh8ay86561fallshrzqvmpla-Microsoft.AspNetCore.App.Ref-7.0.20/share/nuget/source/microsoft.aspnetcore.app.ref/7.0.20/microsoft.aspnetcore.app.ref.7.0.20.nupkg
copying path '/nix/store/r8xyncpy3700rdb3jbp2axzhgqw9masq-Microsoft.NETCore.App.Runtime.Mono.osx-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/66hvhs8g6xqs6n9dgbcdqyq55sg3mkhm-Microsoft.NETCore.App.Host.linux-arm64-7.0.20.drv'...
Running phase: unpackPhase
copying path '/nix/store/kjmjxwb80h5xansrr33r21wajgb3invv-Microsoft.NETCore.App.Runtime.Mono.osx-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/bvv33vydc19q3d67hwr36lmrx9x37p5f-Microsoft.NETCore.App.Host.osx-arm64-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: patchPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.host.linux-arm64/7.0.20
Running phase: updateAutotoolsGnuConfigScriptsPhase
Patchelfing microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/apphost as microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/apphost.48.nix-patched
Running phase: configurePhase
copying path '/nix/store/yv0qx7a9dvy6qarm7xc0ppan1w0bh4cc-Microsoft.NETCore.App.Runtime.linux-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/n2ynb95jhhriad5jj70s95i78rl94jfa-Microsoft.NETCore.App.Host.linux-x64-7.0.20.drv'...
patchelf: cannot find section '.interp'. The input file is most likely statically linked
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
copying path '/nix/store/n9kyiiv2da7b1gvs8ndbv7i93pfagacb-Microsoft.NETCore.App.Runtime.linux-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/dd7dra9k4lqv2mwi7s5g7qd16f1z1h0y-Microsoft.NETCore.App.Host.osx-x64-7.0.20.drv'...
Patchelfing microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/singlefilehost as microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/singlefilehost.48.nix-patched
Running phase: unpackPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.host.osx-arm64/7.0.20
Running phase: unpackPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/j4hl3z9l7xg3nkcnmmpqh53w2hmy65yb-Microsoft.NETCore.App.Host.osx-arm64-7.0.20
checking for references to /build/ in /nix/store/j4hl3z9l7xg3nkcnmmpqh53w2hmy65yb-Microsoft.NETCore.App.Host.osx-arm64-7.0.20...
patching script interpreter paths in /nix/store/j4hl3z9l7xg3nkcnmmpqh53w2hmy65yb-Microsoft.NETCore.App.Host.osx-arm64-7.0.20
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Normalized /nix/store/j4hl3z9l7xg3nkcnmmpqh53w2hmy65yb-Microsoft.NETCore.App.Host.osx-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.host.osx-arm64/7.0.20/microsoft.netcore.app.host.osx-arm64.7.0.20.nupkg
Running phase: configurePhase
shrinking RPATHs of ELF executables and libraries in /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20
shrinking /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/libnethost.so
shrinking /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/apphost
shrinking /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-arm64/7.0.20/runtimes/linux-arm64/native/singlefilehost
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.host.linux-x64/7.0.20
Patchelfing microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/apphost as microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/apphost.48.nix-patched
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.host.osx-x64/7.0.20
copying path '/nix/store/xvzyw6kxxlawzip0i3z3ch4amwxfa4hw-Microsoft.NETCore.App.Runtime.osx-arm64.7.0.20.nupkg' from 'https://cache.nixos.org'...
shrinking RPATHs of ELF executables and libraries in /nix/store/638cr2hg31c5kmjj9j8hd0hhamh2jp6p-Microsoft.NETCore.App.Host.osx-x64-7.0.20
checking for references to /build/ in /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20...
checking for references to /build/ in /nix/store/638cr2hg31c5kmjj9j8hd0hhamh2jp6p-Microsoft.NETCore.App.Host.osx-x64-7.0.20...
patching script interpreter paths in /nix/store/638cr2hg31c5kmjj9j8hd0hhamh2jp6p-Microsoft.NETCore.App.Host.osx-x64-7.0.20
patching script interpreter paths in /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20
Patchelfing microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/singlefilehost as microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/singlefilehost.48.nix-patched
Normalized /nix/store/638cr2hg31c5kmjj9j8hd0hhamh2jp6p-Microsoft.NETCore.App.Host.osx-x64-7.0.20/share/nuget/source/microsoft.netcore.app.host.osx-x64/7.0.20/microsoft.netcore.app.host.osx-x64.7.0.20.nupkg
Normalized /nix/store/y8p025r6vqg9ccnmf0krzffp1kbm9mm1-Microsoft.NETCore.App.Host.linux-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.host.linux-arm64/7.0.20/microsoft.netcore.app.host.linux-arm64.7.0.20.nupkg
copying path '/nix/store/kg7rgg5hnkgdvd490ndmwmj96mk3g934-Microsoft.NETCore.App.Runtime.osx-x64.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/2r9b7ikrnd73dnkl8p7g4z45m5wc832n-Microsoft.NETCore.App.Ref-7.0.20.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20
shrinking /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/libnethost.so
shrinking /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/apphost
shrinking /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.host.linux-x64/7.0.20/runtimes/linux-x64/native/singlefilehost
Running phase: unpackPhase
checking for references to /build/ in /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20...
patching script interpreter paths in /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20
Normalized /nix/store/c6mnhv29ynqhacmcli3jr1cfj3nxvw0f-Microsoft.NETCore.App.Host.linux-x64-7.0.20/share/nuget/source/microsoft.netcore.app.host.linux-x64/7.0.20/microsoft.netcore.app.host.linux-x64.7.0.20.nupkg
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.ref/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/828l3d4ya7qpc70i9ng4nql1mmr2grik-Microsoft.NETCore.App.Ref-7.0.20
checking for references to /build/ in /nix/store/828l3d4ya7qpc70i9ng4nql1mmr2grik-Microsoft.NETCore.App.Ref-7.0.20...
patching script interpreter paths in /nix/store/828l3d4ya7qpc70i9ng4nql1mmr2grik-Microsoft.NETCore.App.Ref-7.0.20
Normalized /nix/store/828l3d4ya7qpc70i9ng4nql1mmr2grik-Microsoft.NETCore.App.Ref-7.0.20/share/nuget/source/microsoft.netcore.app.ref/7.0.20/microsoft.netcore.app.ref.7.0.20.nupkg
copying path '/nix/store/wjn1ia9h0wqy1s6azwydpirf922mjyvq-Microsoft.NETCore.DotNetHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/wq6kicgn1b9js8yjf21sann5bip9pffs-Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/jjnphanjy00n88ml7isbs3a22572g688-Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/sc7xldi2b0m29w5ppc1454vrjywm1bp7-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20.drv'...
building '/nix/store/x8y0xngf5dbgphlxy1bq7va6pbzsg41q-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20.drv'...
building '/nix/store/x2mkja9ydmpz8bhhzj5k78jnn593jfgf-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20.drv'...
Running phase: unpackPhase
copying path '/nix/store/9vwr7vypj1r73gyajs0cp43l5mw0qzlk-Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/2l3331n45j0r3ngz8mv7ips59lnpv5va-Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv'...
Running phase: unpackPhase
copying path '/nix/store/6a3lvclyawmmx1pbv0z3cpgwrhdjz254-dotnet-runtime-6.0.36-linux-x64.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/32wzc4jcvdicvvq5zj54zsbppsvhfq79-dotnet-sdk-7.0.120-linux-x64.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/w5nm5a762x3j7kmld2qr04iafmy3lsmg-fonts.conf' from 'https://cache.nixos.org'...
Running phase: unpackPhase
copying path '/nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin' from 'https://cache.nixos.org'...
Running phase: unpackPhase
copying path '/nix/store/m3kz3hrch1gh3l4ysw4nv3hjz5pqrhcd-python3.12-pyelftools-0.31' from 'https://cache.nixos.org'...
Running phase: patchPhase
copying path '/nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev' from 'https://cache.nixos.org'...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: patchPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: fixupPhase
Running phase: configurePhase
no configure script, doing nothing
Patching package microsoft.netcore.dotnethostpolicy/7.0.20
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/yg1gvs58gyznj7vp1vsaksfv5lnnyp4a-Microsoft.NETCore.DotNetHostPolicy-7.0.20
copying path '/nix/store/hzavk6j40wy6z1klnhk1sxgaz8yf4y4m-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
checking for references to /build/ in /nix/store/yg1gvs58gyznj7vp1vsaksfv5lnnyp4a-Microsoft.NETCore.DotNetHostPolicy-7.0.20...
Running phase: patchPhase
patching script interpreter paths in /nix/store/yg1gvs58gyznj7vp1vsaksfv5lnnyp4a-Microsoft.NETCore.DotNetHostPolicy-7.0.20
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Normalized /nix/store/yg1gvs58gyznj7vp1vsaksfv5lnnyp4a-Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/source/microsoft.netcore.dotnethostpolicy/7.0.20/microsoft.netcore.dotnethostpolicy.7.0.20.nupkg
building '/nix/store/0b6yj90hykn8xs9dfb1d74m798k18ndr-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20.drv'...
Running phase: unpackPhase
copying path '/nix/store/b1shk6d8xpar2fzfnfdyvc9vsyj64755-runtime.linux-arm64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
copying path '/nix/store/c4mdr955x02k9g2w0yc9z9knli210c6w-python3-3.12.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/mzks33n5in9l9knz1fpa3xgcxrg1vkln-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14' from 'https://cache.nixos.org'...
copying path '/nix/store/2jk3ihakigy3gy8kx2dwllqh721g1r03-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/j9nn4hssj0sx05mszczi5c8vqz4lwasl-runtime.linux-x64.Microsoft.DotNet.ILCompiler.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/96xfr6dfx57ir22pj259j3lzby014hwl-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
Running phase: fixupPhase
Patching package microsoft.aspnetcore.app.runtime.linux-x64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/rbsvz7kqz4dxw500igj18nc07v1zl71r-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20
checking for references to /build/ in /nix/store/rbsvz7kqz4dxw500igj18nc07v1zl71r-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20...
patching script interpreter paths in /nix/store/rbsvz7kqz4dxw500igj18nc07v1zl71r-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20
Normalized /nix/store/rbsvz7kqz4dxw500igj18nc07v1zl71r-Microsoft.AspNetCore.App.Runtime.linux-x64-7.0.20/share/nuget/source/microsoft.aspnetcore.app.runtime.linux-x64/7.0.20/microsoft.aspnetcore.app.runtime.linux-x64.7.0.20.nupkg
building '/nix/store/rjk3kz4f4m460fj9x3w3rj26a8s8qg3m-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20.drv'...
Running phase: fixupPhase
Patching package microsoft.aspnetcore.app.runtime.osx-arm64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/h1sy0isd8dvrnwchkbd9lihsg1azy04d-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20
checking for references to /build/ in /nix/store/h1sy0isd8dvrnwchkbd9lihsg1azy04d-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20...
patching script interpreter paths in /nix/store/h1sy0isd8dvrnwchkbd9lihsg1azy04d-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20
Normalized /nix/store/h1sy0isd8dvrnwchkbd9lihsg1azy04d-Microsoft.AspNetCore.App.Runtime.osx-arm64-7.0.20/share/nuget/source/microsoft.aspnetcore.app.runtime.osx-arm64/7.0.20/microsoft.aspnetcore.app.runtime.osx-arm64.7.0.20.nupkg
Running phase: fixupPhase
Patching package microsoft.aspnetcore.app.runtime.osx-x64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/j6ng3d2wmn86gbbpnlawzpaxw54pglqh-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20
checking for references to /build/ in /nix/store/j6ng3d2wmn86gbbpnlawzpaxw54pglqh-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20...
patching script interpreter paths in /nix/store/j6ng3d2wmn86gbbpnlawzpaxw54pglqh-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20
Normalized /nix/store/j6ng3d2wmn86gbbpnlawzpaxw54pglqh-Microsoft.AspNetCore.App.Runtime.osx-x64-7.0.20/share/nuget/source/microsoft.aspnetcore.app.runtime.osx-x64/7.0.20/microsoft.aspnetcore.app.runtime.osx-x64.7.0.20.nupkg
Running phase: fixupPhase
Patching package microsoft.aspnetcore.app.runtime.linux-arm64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/qmdpkl0x7g57711xl68lij0nmrqg8izf-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20
checking for references to /build/ in /nix/store/qmdpkl0x7g57711xl68lij0nmrqg8izf-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20...
patching script interpreter paths in /nix/store/qmdpkl0x7g57711xl68lij0nmrqg8izf-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20
building '/nix/store/mffknf168gg80nv4v7334gddrxjfa4pi-Microsoft.NETCore.DotNetAppHost-7.0.20.drv'...
building '/nix/store/yq678hcpsnv4frrp1qw4kmqvziz74zyd-Microsoft.NETCore.DotNetHost-7.0.20.drv'...
Normalized /nix/store/qmdpkl0x7g57711xl68lij0nmrqg8izf-Microsoft.AspNetCore.App.Runtime.linux-arm64-7.0.20/share/nuget/source/microsoft.aspnetcore.app.runtime.linux-arm64/7.0.20/microsoft.aspnetcore.app.runtime.linux-arm64.7.0.20.nupkg
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
building '/nix/store/3s20d8brizjipryrz5mf2zd3w2f87bjh-Microsoft.NETCore.DotNetHostResolver-7.0.20.drv'...
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.dotnetapphost/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/w1r6yrx3n23n53wbyk13s51p9dgrdwww-Microsoft.NETCore.DotNetAppHost-7.0.20
checking for references to /build/ in /nix/store/w1r6yrx3n23n53wbyk13s51p9dgrdwww-Microsoft.NETCore.DotNetAppHost-7.0.20...
patching script interpreter paths in /nix/store/w1r6yrx3n23n53wbyk13s51p9dgrdwww-Microsoft.NETCore.DotNetAppHost-7.0.20
Normalized /nix/store/w1r6yrx3n23n53wbyk13s51p9dgrdwww-Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/source/microsoft.netcore.dotnetapphost/7.0.20/microsoft.netcore.dotnetapphost.7.0.20.nupkg
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.dotnethost/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/aajajh351zixc8pkj4ybixqq02w0ncrv-Microsoft.NETCore.DotNetHost-7.0.20
checking for references to /build/ in /nix/store/aajajh351zixc8pkj4ybixqq02w0ncrv-Microsoft.NETCore.DotNetHost-7.0.20...
patching script interpreter paths in /nix/store/aajajh351zixc8pkj4ybixqq02w0ncrv-Microsoft.NETCore.DotNetHost-7.0.20
Normalized /nix/store/aajajh351zixc8pkj4ybixqq02w0ncrv-Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/source/microsoft.netcore.dotnethost/7.0.20/microsoft.netcore.dotnethost.7.0.20.nupkg
building '/nix/store/r07zwm752gz8s8snwwid5abg3cj1qcjy-fonts.conf.drv'...
building '/nix/store/qvjlnkmpif31dykipd0rhwq8z17c6ac0-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20.drv'...
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
copying path '/nix/store/ahw5ib9q3fzi321jzi137wjasrwb71c0-runtime.linux-x64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
building '/nix/store/na6gv56jnwncg9nsx0hmhwf8mss1slz8-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv'...
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.dotnethostresolver/7.0.20
Running phase: unpackPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/xw977pk5fs16k7a4adwjzc6w02pb77a5-Microsoft.NETCore.DotNetHostResolver-7.0.20
Running phase: patchPhase
checking for references to /build/ in /nix/store/xw977pk5fs16k7a4adwjzc6w02pb77a5-Microsoft.NETCore.DotNetHostResolver-7.0.20...
patching script interpreter paths in /nix/store/xw977pk5fs16k7a4adwjzc6w02pb77a5-Microsoft.NETCore.DotNetHostResolver-7.0.20
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20
no Makefile or custom buildPhase, doing nothing
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libcoreclr.so
Running phase: installPhase
Running phase: unpackPhase
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Globalization.Native.so
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.IO.Compression.Native.so
Running phase: fixupPhase
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Native.so
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Net.Security.Native.so
Running phase: patchPhase
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Security.Cryptography.Native.OpenSsl.so
Patching package runtime.linux-arm64.microsoft.netcore.dotnethost/7.0.20
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libhostpolicy.so
shrinking /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/runtimes/linux-arm64/native/libhostfxr.so
Running phase: updateAutotoolsGnuConfigScriptsPhase
Patchelfing runtime.linux-arm64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-arm64/native/dotnet as runtime.linux-arm64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-arm64/native/dotnet.48.nix-patched
Running phase: configurePhase
copying path '/nix/store/hbha37v40mpdyyz6nkxkkn8fymibsk0v-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg' from 'https://cache.nixos.org'...
no configure script, doing nothing
shrinking RPATHs of ELF executables and libraries in /nix/store/nacj0130awpcalxk55wdqka9cgj21z41-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20
shrinking /nix/store/nacj0130awpcalxk55wdqka9cgj21z41-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-arm64/native/dotnet
Running phase: buildPhase
checking for references to /build/ in /nix/store/nacj0130awpcalxk55wdqka9cgj21z41-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20...
Normalized /nix/store/xw977pk5fs16k7a4adwjzc6w02pb77a5-Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/source/microsoft.netcore.dotnethostresolver/7.0.20/microsoft.netcore.dotnethostresolver.7.0.20.nupkg
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
patching script interpreter paths in /nix/store/nacj0130awpcalxk55wdqka9cgj21z41-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20
building '/nix/store/z7l12z3d5282880kknr8qsjn5d8kwl7m-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv'...
checking for references to /build/ in /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20...
Running phase: fixupPhase
Patching package runtime.linux-arm64.microsoft.netcore.dotnethostpolicy/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
shrinking RPATHs of ELF executables and libraries in /nix/store/i15x47y8iadrvpxq4v4si8ighhx6dqjb-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
shrinking /nix/store/i15x47y8iadrvpxq4v4si8ighhx6dqjb-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnethostpolicy/7.0.20/runtimes/linux-arm64/native/libhostpolicy.so
checking for references to /build/ in /nix/store/i15x47y8iadrvpxq4v4si8ighhx6dqjb-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20...
patching script interpreter paths in /nix/store/i15x47y8iadrvpxq4v4si8ighhx6dqjb-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
Normalized /nix/store/nacj0130awpcalxk55wdqka9cgj21z41-runtime.linux-arm64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/source/runtime.linux-arm64.microsoft.netcore.dotnethost/7.0.20/runtime.linux-arm64.microsoft.netcore.dotnethost.7.0.20.nupkg
Running phase: unpackPhase
Normalized /nix/store/i15x47y8iadrvpxq4v4si8ighhx6dqjb-runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/source/runtime.linux-arm64.microsoft.netcore.dotnethostpolicy/7.0.20/runtime.linux-arm64.microsoft.netcore.dotnethostpolicy.7.0.20.nupkg
building '/nix/store/9fg5pqxq55grg8rqw0haawdfvm0gzkwj-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20.drv'...
patching script interpreter paths in /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
copying path '/nix/store/arrphvkbplzgdhwba6f6rrmxvrix84fk-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/ajrv4a76mz3dqfjdrwnb4hz1vldp5x5k-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv'...
Running phase: fixupPhase
Patching package runtime.linux-arm64.microsoft.netcore.dotnethostresolver/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: unpackPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/027dg5p706167yd1pf084069crkhg57r-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20
shrinking /nix/store/027dg5p706167yd1pf084069crkhg57r-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnethostresolver/7.0.20/runtimes/linux-arm64/native/libhostfxr.so
checking for references to /build/ in /nix/store/027dg5p706167yd1pf084069crkhg57r-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20...
Running phase: patchPhase
patching script interpreter paths in /nix/store/027dg5p706167yd1pf084069crkhg57r-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: unpackPhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Normalized /nix/store/52abd9ysr4afhr3pqlh7wsfm96ch0n1j-Microsoft.NETCore.App.Runtime.Mono.linux-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.mono.linux-arm64/7.0.20/microsoft.netcore.app.runtime.mono.linux-arm64.7.0.20.nupkg
Running phase: installPhase
Running phase: patchPhase
Normalized /nix/store/027dg5p706167yd1pf084069crkhg57r-runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/source/runtime.linux-arm64.microsoft.netcore.dotnethostresolver/7.0.20/runtime.linux-arm64.microsoft.netcore.dotnethostresolver.7.0.20.nupkg
Running phase: fixupPhase
Patching package runtime.linux-x64.microsoft.netcore.dotnethost/7.0.20
Patchelfing runtime.linux-x64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-x64/native/dotnet as runtime.linux-x64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-x64/native/dotnet.48.nix-patched
shrinking RPATHs of ELF executables and libraries in /nix/store/cp5p15jv3yh7si86f83dnf6bnv9chn4x-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20
shrinking /nix/store/cp5p15jv3yh7si86f83dnf6bnv9chn4x-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnethost/7.0.20/runtimes/linux-x64/native/dotnet
checking for references to /build/ in /nix/store/cp5p15jv3yh7si86f83dnf6bnv9chn4x-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20...
patching script interpreter paths in /nix/store/cp5p15jv3yh7si86f83dnf6bnv9chn4x-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20
Normalized /nix/store/cp5p15jv3yh7si86f83dnf6bnv9chn4x-runtime.linux-x64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/source/runtime.linux-x64.microsoft.netcore.dotnethost/7.0.20/runtime.linux-x64.microsoft.netcore.dotnethost.7.0.20.nupkg
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.linux-x64.microsoft.netcore.dotnethostpolicy/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
shrinking RPATHs of ELF executables and libraries in /nix/store/ppjkyrxi3wihlq161cswk377zksw9ydf-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
shrinking /nix/store/ppjkyrxi3wihlq161cswk377zksw9ydf-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnethostpolicy/7.0.20/runtimes/linux-x64/native/libhostpolicy.so
checking for references to /build/ in /nix/store/ppjkyrxi3wihlq161cswk377zksw9ydf-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20...
patching script interpreter paths in /nix/store/ppjkyrxi3wihlq161cswk377zksw9ydf-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
Normalized /nix/store/ppjkyrxi3wihlq161cswk377zksw9ydf-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/source/runtime.linux-x64.microsoft.netcore.dotnethostpolicy/7.0.20/runtime.linux-x64.microsoft.netcore.dotnethostpolicy.7.0.20.nupkg
copying path '/nix/store/xx5sasxixfg0j8jb9l9j2drzdhkazv1m-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/279b6qsqgpyvnk4m9w788d0jlc1f9gmd-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.linux-x64.microsoft.netcore.dotnethostresolver/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
shrinking RPATHs of ELF executables and libraries in /nix/store/ivpwy14x2x113vdgn8awnx0njn4p7yb0-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20
shrinking /nix/store/ivpwy14x2x113vdgn8awnx0njn4p7yb0-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnethostresolver/7.0.20/runtimes/linux-x64/native/libhostfxr.so
checking for references to /build/ in /nix/store/ivpwy14x2x113vdgn8awnx0njn4p7yb0-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20...
patching script interpreter paths in /nix/store/ivpwy14x2x113vdgn8awnx0njn4p7yb0-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20
Normalized /nix/store/ivpwy14x2x113vdgn8awnx0njn4p7yb0-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/source/runtime.linux-x64.microsoft.netcore.dotnethostresolver/7.0.20/runtime.linux-x64.microsoft.netcore.dotnethostresolver.7.0.20.nupkg
copying path '/nix/store/zq8lb30849brhaq4lmj5za4nnrb942vk-runtime.osx-arm64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/6pph42s9phkx7xyz3g47w8i52b66vb2v-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20.drv'...
copying path '/nix/store/qmndg584wp5smfww5fcm538fbjfimhwi-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/l3hq5hq2y2m5w6hq9ch2s47s27hxzyws-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20.drv'...
Running phase: unpackPhase
Running phase: unpackPhase
copying path '/nix/store/gr04j0ap2vmlsgr9gw71xrz30dhp030l-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/j1pjpn7j6xa962wfy99bqd2sx3ggzgl0-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-arm64.microsoft.netcore.dotnethost/7.0.20
Running phase: patchPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9gpl5dgaffn6lgmwij5vfapp4xs2awiq-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20
Running phase: updateAutotoolsGnuConfigScriptsPhase
checking for references to /build/ in /nix/store/9gpl5dgaffn6lgmwij5vfapp4xs2awiq-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20...
Running phase: configurePhase
patching script interpreter paths in /nix/store/9gpl5dgaffn6lgmwij5vfapp4xs2awiq-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20
no configure script, doing nothing
Running phase: buildPhase
Running phase: patchPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Normalized /nix/store/9gpl5dgaffn6lgmwij5vfapp4xs2awiq-runtime.osx-arm64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/source/runtime.osx-arm64.microsoft.netcore.dotnethost/7.0.20/runtime.osx-arm64.microsoft.netcore.dotnethost.7.0.20.nupkg
copying path '/nix/store/am0jxlsz7rxvdz2a8bbz7qm719c9cjgn-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/as6yyhgw3n7wh1ygzpf3z05ra3nx6nqn-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv'...
copying path '/nix/store/nk78h2zz1lz99yxyzwwys4mi3am9mn1m-runtime.osx-x64.Microsoft.NETCore.DotNetHost.7.0.20.nupkg' from 'https://cache.nixos.org'...
building '/nix/store/grf122855qxl30aj5dsh51cf5jbknhyl-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
copying path '/nix/store/f51m6819x147jcjsfz5i8r3qzi7ggs8d-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver.7.0.20.nupkg' from 'https://cache.nixos.org'...
copying path '/nix/store/87gjn4qfbgpswqzv3q2i72xd51diknqf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy.7.0.20.nupkg' from 'https://cache.nixos.org'...
Running phase: unpackPhase
Running phase: fixupPhase
Running phase: patchPhase
Patching package runtime.osx-arm64.microsoft.netcore.dotnethostpolicy/7.0.20
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0yr850699naya9czfrsy452p0qn7fbz1-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
checking for references to /build/ in /nix/store/0yr850699naya9czfrsy452p0qn7fbz1-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20...
patching script interpreter paths in /nix/store/0yr850699naya9czfrsy452p0qn7fbz1-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
Running phase: fixupPhase
Running phase: fixupPhase
Normalized /nix/store/0yr850699naya9czfrsy452p0qn7fbz1-runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/source/runtime.osx-arm64.microsoft.netcore.dotnethostpolicy/7.0.20/runtime.osx-arm64.microsoft.netcore.dotnethostpolicy.7.0.20.nupkg
Patching package microsoft.netcore.app.crossgen2.linux-x64/7.0.20
Patching package runtime.osx-arm64.microsoft.netcore.dotnethostresolver/7.0.20
building '/nix/store/kpyzpw5xb5p2vawxxy2hgnkqqxrv6kv6-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/g7nc4101g7dnxkdwbmrvj3k5ran2zn98-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20
checking for references to /build/ in /nix/store/g7nc4101g7dnxkdwbmrvj3k5ran2zn98-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20...
patching script interpreter paths in /nix/store/g7nc4101g7dnxkdwbmrvj3k5ran2zn98-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20
Normalized /nix/store/g7nc4101g7dnxkdwbmrvj3k5ran2zn98-runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/source/runtime.osx-arm64.microsoft.netcore.dotnethostresolver/7.0.20/runtime.osx-arm64.microsoft.netcore.dotnethostresolver.7.0.20.nupkg
building '/nix/store/0zk4nmksi5dhmjy13bsyzfpcdbxrmm97-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20.drv'...
Running phase: unpackPhase
Patchelfing microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/crossgen2 as microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/crossgen2.48.nix-patched
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: patchPhase
Running phase: configurePhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: configurePhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-x64.microsoft.netcore.dotnethost/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/ax1jznj24hdxfx8qlcjxr0fahq4i6hm1-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20
checking for references to /build/ in /nix/store/ax1jznj24hdxfx8qlcjxr0fahq4i6hm1-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20...
patching script interpreter paths in /nix/store/ax1jznj24hdxfx8qlcjxr0fahq4i6hm1-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20
Normalized /nix/store/ax1jznj24hdxfx8qlcjxr0fahq4i6hm1-runtime.osx-x64.Microsoft.NETCore.DotNetHost-7.0.20/share/nuget/source/runtime.osx-x64.microsoft.netcore.dotnethost/7.0.20/runtime.osx-x64.microsoft.netcore.dotnethost.7.0.20.nupkg
building '/nix/store/nc1dp1pqn7rfqr2xz47769b682xdk147-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Patchelfing runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/apphost as runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/apphost.48.nix-patched
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Patchelfing runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/singlefilehost as runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/singlefilehost.48.nix-patched
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
shrinking RPATHs of ELF executables and libraries in /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libjitinterface_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libclrjit_universal_arm64_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libclrjit_universal_arm_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libclrjit_unix_x64_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libclrjit_win_x64_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/libclrjit_win_x86_x64.so
shrinking /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/tools/crossgen2
shrinking RPATHs of ELF executables and libraries in /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20
shrinking /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/libnethost.so
shrinking /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/apphost
shrinking /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-arm64/native/singlefilehost
checking for references to /build/ in /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20...
checking for references to /build/ in /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20...
patching script interpreter paths in /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20
patching script interpreter paths in /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20
Normalized /nix/store/kf5v5495ppm223lpnvam3wyv77ijv9qc-runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/source/runtime.linux-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtime.linux-arm64.microsoft.netcore.dotnetapphost.7.0.20.nupkg
building '/nix/store/35sl4fxgn6fr55ciw4k4agzxl0rkhrag-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20.drv'...
Normalized /nix/store/mia0q9431kbrnmjavfnx8hfp32zry037-Microsoft.NETCore.App.Crossgen2.linux-x64-7.0.20/share/nuget/source/microsoft.netcore.app.crossgen2.linux-x64/7.0.20/microsoft.netcore.app.crossgen2.linux-x64.7.0.20.nupkg
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.mono.linux-x64/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
building '/nix/store/9m6iy7lk06h9b80wgwja67pwgjsxbcn1-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv'...
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: unpackPhase
Running phase: installPhase
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.mono.osx-arm64/7.0.20
Patchelfing runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/apphost as runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/apphost.48.nix-patched
Patchelfing runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/singlefilehost as runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/singlefilehost.48.nix-patched
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.mono.osx-x64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20
shrinking /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/libnethost.so
shrinking /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/apphost
shrinking /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtimes/linux-x64/native/singlefilehost
checking for references to /build/ in /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20...
patching script interpreter paths in /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libcoreclr.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Globalization.Native.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.IO.Compression.Native.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Native.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Net.Security.Native.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libhostpolicy.so
shrinking /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/runtimes/linux-x64/native/libhostfxr.so
shrinking RPATHs of ELF executables and libraries in /nix/store/yh8fvz135y00il6rav7ijbsyn6rc4vgv-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20
Normalized /nix/store/ah9y5sw6p5hr0b6zd1lnz2yfp3h7ww03-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/source/runtime.linux-x64.microsoft.netcore.dotnetapphost/7.0.20/runtime.linux-x64.microsoft.netcore.dotnetapphost.7.0.20.nupkg
building '/nix/store/gi2yi3j2hknrmhflrihncjvgfzzwq3ag-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20.drv'...
checking for references to /build/ in /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20...
patching script interpreter paths in /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20
checking for references to /build/ in /nix/store/yh8fvz135y00il6rav7ijbsyn6rc4vgv-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20...
patching script interpreter paths in /nix/store/yh8fvz135y00il6rav7ijbsyn6rc4vgv-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/fsxswzxynzvwwr1y6v435jda4ian5m6i-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20
checking for references to /build/ in /nix/store/fsxswzxynzvwwr1y6v435jda4ian5m6i-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20...
patching script interpreter paths in /nix/store/fsxswzxynzvwwr1y6v435jda4ian5m6i-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20
Running phase: unpackPhase
Normalized /nix/store/fsxswzxynzvwwr1y6v435jda4ian5m6i-Microsoft.NETCore.App.Runtime.Mono.osx-x64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.mono.osx-x64/7.0.20/microsoft.netcore.app.runtime.mono.osx-x64.7.0.20.nupkg
Normalized /nix/store/yh8fvz135y00il6rav7ijbsyn6rc4vgv-Microsoft.NETCore.App.Runtime.Mono.osx-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.mono.osx-arm64/7.0.20/microsoft.netcore.app.runtime.mono.osx-arm64.7.0.20.nupkg
building '/nix/store/6db58rgbqn61wqgv79f579s47wvhf7lq-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20.drv'...
Normalized /nix/store/a8hwkjwgacdfhp8r5qc7f3l1nczm12af-Microsoft.NETCore.App.Runtime.Mono.linux-x64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.mono.linux-x64/7.0.20/microsoft.netcore.app.runtime.mono.linux-x64.7.0.20.nupkg
building '/nix/store/0nb9q12vzs1g63x4fnfrz4jk92fhz7cd-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
copying path '/nix/store/7lw06kaw0fqqs7vlmbvyk0yn7jwnx87s-npm-config-hook' from 'https://cache.nixos.org'...
building '/nix/store/yjv2zdhxf1bkwrk5240dyr9jq5w6fdnj-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv'...
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.linux-arm64/7.0.20
Patchelfing microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/createdump as microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/createdump.49.nix-patched
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.linux-x64/7.0.20
Patchelfing microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/createdump as microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/createdump.49.nix-patched
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.osx-arm64/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-arm64.microsoft.netcore.dotnetapphost/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/3d67g2pn0jmf0cg1yfs8fia589zp2805-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20
checking for references to /build/ in /nix/store/3d67g2pn0jmf0cg1yfs8fia589zp2805-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20...
patching script interpreter paths in /nix/store/3d67g2pn0jmf0cg1yfs8fia589zp2805-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20
Normalized /nix/store/3d67g2pn0jmf0cg1yfs8fia589zp2805-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/source/runtime.osx-arm64.microsoft.netcore.dotnetapphost/7.0.20/runtime.osx-arm64.microsoft.netcore.dotnetapphost.7.0.20.nupkg
building '/nix/store/135xsk3cbvm61038nlc5r82b6f2a8fmz-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libclrgc.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libclrjit.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libcoreclr.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libcoreclrtraceptprovider.so
shrinking RPATHs of ELF executables and libraries in /nix/store/mprz241vj4wjwa0qzvaj3bnnxbfdafk1-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20
checking for references to /build/ in /nix/store/mprz241vj4wjwa0qzvaj3bnnxbfdafk1-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20...
patching script interpreter paths in /nix/store/mprz241vj4wjwa0qzvaj3bnnxbfdafk1-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20
Normalized /nix/store/mprz241vj4wjwa0qzvaj3bnnxbfdafk1-Microsoft.NETCore.App.Runtime.osx-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.osx-arm64/7.0.20/microsoft.netcore.app.runtime.osx-arm64.7.0.20.nupkg
building '/nix/store/2xvw9zgc4afrbgkzn8l4dbi7nafyn55k-dotnet-runtime-6.0.36.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libclrgc.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libclrjit.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libcoreclr.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libcoreclrtraceptprovider.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libmscordaccore.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libmscordbi.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Globalization.Native.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.IO.Compression.Native.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Native.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Net.Security.Native.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libhostpolicy.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/libhostfxr.so
shrinking /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-arm64/7.0.20/runtimes/linux-arm64/native/createdump
checking for references to /build/ in /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20...
patching script interpreter paths in /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20
Normalized /nix/store/2j079gkqnyishjghbxr9mn9dzcwfv2ix-Microsoft.NETCore.App.Runtime.linux-arm64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.linux-arm64/7.0.20/microsoft.netcore.app.runtime.linux-arm64.7.0.20.nupkg
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libmscordaccore.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libmscordbi.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Globalization.Native.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.IO.Compression.Native.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Native.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Net.Security.Native.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libhostpolicy.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/libhostfxr.so
shrinking /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/packages/microsoft.netcore.app.runtime.linux-x64/7.0.20/runtimes/linux-x64/native/createdump
checking for references to /build/ in /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20...
patching script interpreter paths in /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20
Normalized /nix/store/886ghllaq664ly51nbmc53jblc2kvxy5-Microsoft.NETCore.App.Runtime.linux-x64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.linux-x64/7.0.20/microsoft.netcore.app.runtime.linux-x64.7.0.20.nupkg
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package microsoft.netcore.app.runtime.osx-x64/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/idrh9bpzxih3y1byvrr7wz4favb5fxj5-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20
checking for references to /build/ in /nix/store/idrh9bpzxih3y1byvrr7wz4favb5fxj5-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20...
patching script interpreter paths in /nix/store/idrh9bpzxih3y1byvrr7wz4favb5fxj5-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20
Normalized /nix/store/idrh9bpzxih3y1byvrr7wz4favb5fxj5-Microsoft.NETCore.App.Runtime.osx-x64-7.0.20/share/nuget/source/microsoft.netcore.app.runtime.osx-x64/7.0.20/microsoft.netcore.app.runtime.osx-x64.7.0.20.nupkg
building '/nix/store/z5myg5nd9nf0l18m4hqjb41isdl2bgfs-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20.drv'...
building '/nix/store/29rcpcr6pp19pkyn2vdwxc0qdf00nl9f-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20.drv'...
building '/nix/store/j92if0fqsm805n2sc30ng1pyghahp5lp-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/6a3lvclyawmmx1pbv0z3cpgwrhdjz254-dotnet-runtime-6.0.36-linux-x64.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1728963921 of file "./shared/Microsoft.NETCore.App/6.0.36/System.Xml.XPath.XDocument.dll"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /build/ in /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36...
patching script interpreter paths in /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36
stripping (with command strip and flags -S -p) in  /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/dih8vf5naf93c0wcfxqa9pll3k7iv9bm-gcc-14-20241116/lib'),
          PosixPath('/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/lib'),
Running phase: unpackPhase
Running phase: unpackPhase
          PosixPath('/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/qj3l9cxfj8hwib1496af23aclj52xabk-curl-8.12.0-dev/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/7scdhgngdava24rjjz5rhzarw3mrqzxl-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/gv1757ayjx08vj3jwaldj7fhdfg8kw0a-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/mp1ck5fd06fj1is6js0p2a82ah3727dw-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/jhb5sz19kdh69cb87qjwb87b3fn98g8i-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/q1l9jrra9djlmrghdz8q6bnfhib8076y-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/wm87zrqsi07as7jvr3lyzawhlql577l7-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/7dp0ay805yh80xvxmdad49hwyqaqzg37-openssl-3.4.1-dev/lib'),
          PosixPath('/nix/store/hk3rdjmnag5sk9mnri3k0xyj425sx6qv-openssl-3.4.1-bin/lib'),
          PosixPath('/nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib'),
          PosixPath('/nix/store/j5qbqqwazw9lgdzv6hpkp2565bhbsz29-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/gyhf8axd0fa8l9rkz1v4sip1fi9h61gd-publicsuffix-list-0-unstable-2025-01-16/lib'),
          PosixPath('/nix/store/9w08xq7p1h2xc6qwqiv5fn09cz80csp9-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/b8h2b0jjxajjz0768cx81d40ixgwv2ii-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/kfbkndd5rn6mrh3lwc8ykss9xxv4jzhb-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/ms1vcpk06m5szgr1lyraasjimml78v6z-curl-8.12.0-bin/lib'),
          PosixPath('/nix/store/simdgzgxrcqkvak7zpczr176rgbar3s5-curl-8.12.0/lib'),
          PosixPath('/nix/store/crrq8x5b67ggbpw4j9zgqjavynqszfd2-xmlstarlet-1.6.1/lib'),
          PosixPath('/nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev/lib'),
          PosixPath('/nix/store/gvz17z67ivn2qvdp047s9nn5w3i2f4zq-liburcu-0.15.0-dev/lib'),
          PosixPath('/nix/store/5z7w3x2zx1vvv3kc871ms72qzzrlcv64-liburcu-0.15.0/lib'),
          PosixPath('/nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin/lib'),
          PosixPath('/nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib'),
          PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/dih8vf5naf93c0wcfxqa9pll3k7iv9bm-gcc-14-20241116/lib'),
          PosixPath('/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/lib'),
          PosixPath('/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/qj3l9cxfj8hwib1496af23aclj52xabk-curl-8.12.0-dev/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/7scdhgngdava24rjjz5rhzarw3mrqzxl-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/gv1757ayjx08vj3jwaldj7fhdfg8kw0a-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/mp1ck5fd06fj1is6js0p2a82ah3727dw-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/jhb5sz19kdh69cb87qjwb87b3fn98g8i-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/q1l9jrra9djlmrghdz8q6bnfhib8076y-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/wm87zrqsi07as7jvr3lyzawhlql577l7-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/7dp0ay805yh80xvxmdad49hwyqaqzg37-openssl-3.4.1-dev/lib'),
          PosixPath('/nix/store/hk3rdjmnag5sk9mnri3k0xyj425sx6qv-openssl-3.4.1-bin/lib'),
          PosixPath('/nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib'),
          PosixPath('/nix/store/j5qbqqwazw9lgdzv6hpkp2565bhbsz29-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/gyhf8axd0fa8l9rkz1v4sip1fi9h61gd-publicsuffix-list-0-unstable-2025-01-16/lib'),
          PosixPath('/nix/store/9w08xq7p1h2xc6qwqiv5fn09cz80csp9-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/b8h2b0jjxajjz0768cx81d40ixgwv2ii-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/kfbkndd5rn6mrh3lwc8ykss9xxv4jzhb-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/ms1vcpk06m5szgr1lyraasjimml78v6z-curl-8.12.0-bin/lib'),
          PosixPath('/nix/store/simdgzgxrcqkvak7zpczr176rgbar3s5-curl-8.12.0/lib'),
          PosixPath('/nix/store/crrq8x5b67ggbpw4j9zgqjavynqszfd2-xmlstarlet-1.6.1/lib'),
          PosixPath('/nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev/lib'),
          PosixPath('/nix/store/gvz17z67ivn2qvdp047s9nn5w3i2f4zq-liburcu-0.15.0-dev/lib'),
          PosixPath('/nix/store/5z7w3x2zx1vvv3kc871ms72qzzrlcv64-liburcu-0.15.0/lib'),
          PosixPath('/nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin/lib'),
          PosixPath('/nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib')],
 'paths': [PosixPath('/nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/dotnet
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/dotnet
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/createdump
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/createdump
    libmscordaccore.so -> found: /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libSystem.Globalization.Native.so
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
setting RPATH to: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libSystem.IO.Compression.Native.so
    libz.so.1 -> found: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
setting RPATH to: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libdbgshim.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libSystem.Net.Security.Native.so
    libgssapi_krb5.so -> found: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
setting RPATH to: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libSystem.Security.Cryptography.Native.OpenSsl.so
    libssl.so -> found: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
setting RPATH to: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libcoreclrtraceptprovider.so
    liblttng-ust.so.0 -> found: /nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libcoreclr.so
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libmscordbi.so
    libmscordaccore.so -> found: /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libmscordaccore.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libSystem.Native.so
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libhostpolicy.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App/6.0.36/libclrjit.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: unpackPhase
Running phase: configurePhase
searching for dependencies of /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/host/fxr/6.0.36/libhostfxr.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: patchPhase
Running phase: patchPhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: configurePhase
rewriting symlink /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/bin/dotnet to be relative to /nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
building '/nix/store/lllhn9xyynq6zjj19sysx5jbvaq22dkb-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20.drv'...
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-x64.microsoft.netcore.dotnetapphost/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/ixxw8zya4wkk6gcrihhw6rd62jwkf2hq-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20
checking for references to /build/ in /nix/store/ixxw8zya4wkk6gcrihhw6rd62jwkf2hq-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20...
patching script interpreter paths in /nix/store/ixxw8zya4wkk6gcrihhw6rd62jwkf2hq-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20
Normalized /nix/store/ixxw8zya4wkk6gcrihhw6rd62jwkf2hq-runtime.osx-x64.Microsoft.NETCore.DotNetAppHost-7.0.20/share/nuget/source/runtime.osx-x64.microsoft.netcore.dotnetapphost/7.0.20/runtime.osx-x64.microsoft.netcore.dotnetapphost.7.0.20.nupkg
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-x64.microsoft.netcore.dotnethostpolicy/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/mmd99ckwzmbib54bp4kdw95sdvqmp0sf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
checking for references to /build/ in /nix/store/mmd99ckwzmbib54bp4kdw95sdvqmp0sf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20...
patching script interpreter paths in /nix/store/mmd99ckwzmbib54bp4kdw95sdvqmp0sf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20
Normalized /nix/store/mmd99ckwzmbib54bp4kdw95sdvqmp0sf-runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy-7.0.20/share/nuget/source/runtime.osx-x64.microsoft.netcore.dotnethostpolicy/7.0.20/runtime.osx-x64.microsoft.netcore.dotnethostpolicy.7.0.20.nupkg
building '/nix/store/7y441gvwmp4366l0jzjhwbs1lbjimja6-dotnet-runtime-wrapped-6.0.36.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Patching package runtime.osx-x64.microsoft.netcore.dotnethostresolver/7.0.20
shrinking RPATHs of ELF executables and libraries in /nix/store/vqhm6l3jnxgk1bdfvnj9ppzdxfsk7638-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20
checking for references to /build/ in /nix/store/vqhm6l3jnxgk1bdfvnj9ppzdxfsk7638-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20...
patching script interpreter paths in /nix/store/vqhm6l3jnxgk1bdfvnj9ppzdxfsk7638-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20
Normalized /nix/store/vqhm6l3jnxgk1bdfvnj9ppzdxfsk7638-runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver-7.0.20/share/nuget/source/runtime.osx-x64.microsoft.netcore.dotnethostresolver/7.0.20/runtime.osx-x64.microsoft.netcore.dotnethostresolver.7.0.20.nupkg
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/bymxaa8xy2rq0g2rd6wpljk5dkz4baki-dotnet-runtime-wrapped-6.0.36
checking for references to /build/ in /nix/store/bymxaa8xy2rq0g2rd6wpljk5dkz4baki-dotnet-runtime-wrapped-6.0.36...
patching script interpreter paths in /nix/store/bymxaa8xy2rq0g2rd6wpljk5dkz4baki-dotnet-runtime-wrapped-6.0.36
Running phase: installCheckPhase

global.json file:
  Not found

Host:
  Version:      6.0.36
  Architecture: x64
  Commit:       f1dd57165b

.NET SDKs installed:
  No SDKs were found.

.NET runtimes installed:
  Microsoft.NETCore.App 6.0.36 [/nix/store/ald7svwgxjx44awbgwdzq5li7nsflf9p-dotnet-runtime-6.0.36/share/dotnet/shared/Microsoft.NETCore.App]

Download .NET:
  https://aka.ms/dotnet-download

Learn about .NET Runtimes and SDKs:
  https://aka.ms/dotnet/runtimes-sdk-info
Running phase: fixupPhase
Patching package runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Patchelfing runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/ilc as runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/ilc.48.nix-patched
shrinking RPATHs of ELF executables and libraries in /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Globalization.Native.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.IO.Compression.Native.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Native.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Net.Security.Native.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Globalization.Native.so.dbg
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.IO.Compression.Native.so.dbg
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Native.so.dbg
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Net.Security.Native.so.dbg
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/framework/libSystem.Security.Cryptography.Native.OpenSsl.so.dbg
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libclrjit_universal_arm64_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libclrjit_universal_arm_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libclrjit_unix_x64_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libclrjit_win_x64_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libclrjit_win_x86_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libjitinterface_x64.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/libobjwriter.so
shrinking /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/tools/ilc
checking for references to /build/ in /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20...
patching script interpreter paths in /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20
Normalized /nix/store/qkskh69z68i2y4mal6cf7nfr4v5daigf-runtime.linux-x64.Microsoft.DotNet.ILCompiler-7.0.20/share/nuget/source/runtime.linux-x64.microsoft.dotnet.ilcompiler/7.0.20/runtime.linux-x64.microsoft.dotnet.ilcompiler.7.0.20.nupkg
building '/nix/store/ryj1z9chpl5ikvj92w9f4cigv2b6d4cw-dotnet-sdk-7.0.120.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/32wzc4jcvdicvvq5zj54zsbppsvhfq79-dotnet-sdk-7.0.120-linux-x64.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1716408002 of file "./sdk/7.0.120/SDKPrecomputedAssemblyReferences.cache"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /build/ in /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120...
patching script interpreter paths in /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120
stripping (with command strip and flags -S -p) in  /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/dih8vf5naf93c0wcfxqa9pll3k7iv9bm-gcc-14-20241116/lib'),
          PosixPath('/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/lib'),
          PosixPath('/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/qj3l9cxfj8hwib1496af23aclj52xabk-curl-8.12.0-dev/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/7scdhgngdava24rjjz5rhzarw3mrqzxl-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/gv1757ayjx08vj3jwaldj7fhdfg8kw0a-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/mp1ck5fd06fj1is6js0p2a82ah3727dw-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/jhb5sz19kdh69cb87qjwb87b3fn98g8i-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/q1l9jrra9djlmrghdz8q6bnfhib8076y-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/wm87zrqsi07as7jvr3lyzawhlql577l7-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/7dp0ay805yh80xvxmdad49hwyqaqzg37-openssl-3.4.1-dev/lib'),
          PosixPath('/nix/store/hk3rdjmnag5sk9mnri3k0xyj425sx6qv-openssl-3.4.1-bin/lib'),
          PosixPath('/nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib'),
          PosixPath('/nix/store/j5qbqqwazw9lgdzv6hpkp2565bhbsz29-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/gyhf8axd0fa8l9rkz1v4sip1fi9h61gd-publicsuffix-list-0-unstable-2025-01-16/lib'),
          PosixPath('/nix/store/9w08xq7p1h2xc6qwqiv5fn09cz80csp9-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/b8h2b0jjxajjz0768cx81d40ixgwv2ii-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/kfbkndd5rn6mrh3lwc8ykss9xxv4jzhb-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/ms1vcpk06m5szgr1lyraasjimml78v6z-curl-8.12.0-bin/lib'),
          PosixPath('/nix/store/simdgzgxrcqkvak7zpczr176rgbar3s5-curl-8.12.0/lib'),
          PosixPath('/nix/store/crrq8x5b67ggbpw4j9zgqjavynqszfd2-xmlstarlet-1.6.1/lib'),
          PosixPath('/nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev/lib'),
          PosixPath('/nix/store/gvz17z67ivn2qvdp047s9nn5w3i2f4zq-liburcu-0.15.0-dev/lib'),
          PosixPath('/nix/store/5z7w3x2zx1vvv3kc871ms72qzzrlcv64-liburcu-0.15.0/lib'),
          PosixPath('/nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin/lib'),
          PosixPath('/nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib'),
          PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/dih8vf5naf93c0wcfxqa9pll3k7iv9bm-gcc-14-20241116/lib'),
          PosixPath('/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/lib'),
          PosixPath('/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/qj3l9cxfj8hwib1496af23aclj52xabk-curl-8.12.0-dev/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/7scdhgngdava24rjjz5rhzarw3mrqzxl-nghttp2-1.64.0-dev/lib'),
          PosixPath('/nix/store/gv1757ayjx08vj3jwaldj7fhdfg8kw0a-nghttp2-1.64.0-lib/lib'),
          PosixPath('/nix/store/mp1ck5fd06fj1is6js0p2a82ah3727dw-nghttp2-1.64.0/lib'),
          PosixPath('/nix/store/jhb5sz19kdh69cb87qjwb87b3fn98g8i-libidn2-2.3.7-dev/lib'),
          PosixPath('/nix/store/q1l9jrra9djlmrghdz8q6bnfhib8076y-libidn2-2.3.7-bin/lib'),
          PosixPath('/nix/store/wm87zrqsi07as7jvr3lyzawhlql577l7-libidn2-2.3.7/lib'),
          PosixPath('/nix/store/7dp0ay805yh80xvxmdad49hwyqaqzg37-openssl-3.4.1-dev/lib'),
          PosixPath('/nix/store/hk3rdjmnag5sk9mnri3k0xyj425sx6qv-openssl-3.4.1-bin/lib'),
          PosixPath('/nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib'),
          PosixPath('/nix/store/j5qbqqwazw9lgdzv6hpkp2565bhbsz29-libpsl-0.21.5-dev/lib'),
          PosixPath('/nix/store/gyhf8axd0fa8l9rkz1v4sip1fi9h61gd-publicsuffix-list-0-unstable-2025-01-16/lib'),
          PosixPath('/nix/store/9w08xq7p1h2xc6qwqiv5fn09cz80csp9-libpsl-0.21.5/lib'),
          PosixPath('/nix/store/b8h2b0jjxajjz0768cx81d40ixgwv2ii-libssh2-1.11.1-dev/lib'),
          PosixPath('/nix/store/kfbkndd5rn6mrh3lwc8ykss9xxv4jzhb-libssh2-1.11.1/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/ms1vcpk06m5szgr1lyraasjimml78v6z-curl-8.12.0-bin/lib'),
          PosixPath('/nix/store/simdgzgxrcqkvak7zpczr176rgbar3s5-curl-8.12.0/lib'),
          PosixPath('/nix/store/crrq8x5b67ggbpw4j9zgqjavynqszfd2-xmlstarlet-1.6.1/lib'),
          PosixPath('/nix/store/8j5xklba9apfbfwa2j7xgcy9smqk3mrx-lttng-ust-2.12.2-dev/lib'),
          PosixPath('/nix/store/gvz17z67ivn2qvdp047s9nn5w3i2f4zq-liburcu-0.15.0-dev/lib'),
          PosixPath('/nix/store/5z7w3x2zx1vvv3kc871ms72qzzrlcv64-liburcu-0.15.0/lib'),
          PosixPath('/nix/store/33nzw4bhdp7arg7giskbq73nj44n6m9r-lttng-ust-2.12.2-bin/lib'),
          PosixPath('/nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib')],
 'paths': [PosixPath('/nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/dotnet
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/dotnet
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/7.0.20/runtimes/linux-x64/native/apphost
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/7.0.20/runtimes/linux-x64/native/apphost
    libssl.so -> found: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
    libgssapi_krb5.so -> found: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib:/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib:/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/7.0.20/runtimes/linux-x64/native/singlefilehost
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/7.0.20/runtimes/linux-x64/native/singlefilehost
    libssl.so -> found: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
    libgssapi_krb5.so -> found: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libz.so.1 -> found: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib:/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib:/nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib:/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/7.0.20/runtimes/linux-x64/native/libnethost.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/host/fxr/7.0.20/libhostfxr.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/sdk/7.0.120/AppHostTemplate/apphost
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/sdk/7.0.120/AppHostTemplate/apphost
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libhostpolicy.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libSystem.Native.so
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libSystem.Security.Cryptography.Native.OpenSsl.so
    libssl.so -> found: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
setting RPATH to: /nix/store/z2g8g76mw8xkyniz5yxnrn8r0gpdckzy-openssl-3.4.1/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libSystem.IO.Compression.Native.so
    libz.so.1 -> found: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
setting RPATH to: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libSystem.Globalization.Native.so
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
setting RPATH to: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
setting interpreter of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/createdump
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/createdump
    libmscordaccore.so -> found: /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libmscordbi.so
    libmscordaccore.so -> found: /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libmscordaccore.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libcoreclrtraceptprovider.so
    liblttng-ust.so.0 -> found: /nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/3dz8chsv56gjq6qlad2kzs90c44jwisl-lttng-ust-2.12.2/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libclrjit.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libclrgc.so
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libSystem.Net.Security.Native.so
    libgssapi_krb5.so -> found: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
setting RPATH to: /nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib
searching for dependencies of /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App/7.0.20/libcoreclr.so
    libicui18n.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libicuuc.so -> found: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/bin/dotnet to be relative to /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120
building '/nix/store/7nv2z0zfy4ckiqm4x3arvvr1q08hk1qv-dotnet-sdk-wrapped-7.0.120.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/qw01bi751hrd1kkrzhhqsxd1qdjcgklq-dotnet-sdk-wrapped-7.0.120
checking for references to /build/ in /nix/store/qw01bi751hrd1kkrzhhqsxd1qdjcgklq-dotnet-sdk-wrapped-7.0.120...
patching script interpreter paths in /nix/store/qw01bi751hrd1kkrzhhqsxd1qdjcgklq-dotnet-sdk-wrapped-7.0.120
Running phase: installCheckPhase
.NET SDK:
 Version:   7.0.120
 Commit:    25b977658c

Runtime Environment:
 OS Name:     Linux
 OS Version:
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/sdk/7.0.120/

Host:
  Version:      7.0.20
  Architecture: x64
  Commit:       0fb6ac59fb

.NET SDKs installed:
  7.0.120 [/nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 7.0.20 [/nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 7.0.20 [/nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  Not set

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
building '/nix/store/a6ww4b5lz128s4llff7b4nvg4kxjabdl-dotnet-combined.drv'...
created 12 symlinks in user environment
building '/nix/store/057ba1c7lyhy9prrj0mmb82fnmg9m80f-dotnet-wrapped-combined.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/c7gqn3whpwcmflakhpzyzjd4x49rgswy-dotnet-wrapped-combined
checking for references to /build/ in /nix/store/c7gqn3whpwcmflakhpzyzjd4x49rgswy-dotnet-wrapped-combined...
patching script interpreter paths in /nix/store/c7gqn3whpwcmflakhpzyzjd4x49rgswy-dotnet-wrapped-combined
Running phase: installCheckPhase
.NET SDK:
 Version:   7.0.120
 Commit:    25b977658c

Runtime Environment:
 OS Name:     Linux
 OS Version:
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/sczmbhabrl1c1b98iq86ncpqxbw2d7zw-dotnet-sdk-7.0.120/share/dotnet/sdk/7.0.120/

Host:
  Version:      7.0.20
  Architecture: x64
  Commit:       0fb6ac59fb

.NET SDKs installed:
  7.0.120 [/nix/store/52r39va37m0qdj9aaa243c6838cbc5x5-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 7.0.20 [/nix/store/52r39va37m0qdj9aaa243c6838cbc5x5-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 6.0.36 [/nix/store/52r39va37m0qdj9aaa243c6838cbc5x5-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 7.0.20 [/nix/store/52r39va37m0qdj9aaa243c6838cbc5x5-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  Not set

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download


--- SHOWING ERROR LOG FOR Avalonia-11.0.11 ----------------------
The update script for Avalonia-11.0.11 failed with exit code 1
```
generated diff
```diff
diff --git a/pkgs/by-name/av/avalonia/npm-deps.nix b/pkgs/by-name/av/avalonia/npm-deps.nix
index 0fe6baaaf664..c7380c7fc911 100644
--- a/pkgs/by-name/av/avalonia/npm-deps.nix
+++ b/pkgs/by-name/av/avalonia/npm-deps.nix
@@ -9,6 +9,6 @@
   }
   {
     path = "src/Browser/Avalonia.Browser/webapp";
-    hash = "sha256-LTQzT4ycLyGQs9T0sa2k/0wfG1GWCdeH9Wx2KeecOyU=";
+    hash = "sha256-aHF2enlIpeBi3a7rN0nBI24eztxC4nZC+g+4sRc12b4=";
   }
 ]
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 3bea156c1c91..0fba50c2fa1e 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -47,14 +47,14 @@ stdenvNoCC.mkDerivation (
     }
     rec {
       pname = "Avalonia";
-      version = "11.0.11";
+      version = "11.2.5";
 
       src = fetchFromGitHub {
         owner = "AvaloniaUI";
         repo = "Avalonia";
         rev = version;
         fetchSubmodules = true;
-        hash = "sha256-Du8DEsZKl7rnVH9YZKAWTCpEQ/5HrNlgacgK/46kx/o=";
+        hash = "sha256-uzvM/QSLQ+RncFrGJAm986LC0JuBG4+sAULURSrrOdo=";
       };
 
       patches = [

```
