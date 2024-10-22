From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PureRef
Date: Tue, 22 Oct 2024 19:04:42 +0000
Message-ID: <349517.c2430035293@nixpkgs.nixlore.dev>
In-Reply-To: <349517@nixpkgs.nixlore.dev>
References: <349517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349517#issuecomment-2430035293
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to install pureref and found the same issue, I was about to start looking into creating a PR but then found this issue.


@ElnuDev Although not ideal would it be an alternative to do something similar as what is done with the DisplayLink drivers by prefetching the binary into the store?
See https://nixos.wiki/wiki/Displaylink for reference.

Nix file in charge of checking for the pre-existing file is here https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/displaylink/default.nix#L33-L54

I could give it a shot by implementing it this way as an alternative.

Update:
I made a quick commit with only User-Agent added similar to how they've done it in the AUR package.
https://github.com/husjon/nixpkgs/compare/master...husjon:nixpkgs:pureref-add_custom_user_agent

Update 2:
I've made another commit using requireFile.
This will tell the user that the needs to be downloaded manaully and the steps required to do so.
https://github.com/husjon/nixpkgs/compare/master...husjon:nixpkgs:pureref-prefetch_requirement


Example where binary has not been prefetched:
```
error: builder for '/nix/store/fmnfx6qijm1qlghzimp5sqqfv6ssj8fb-PureRef-2.0.3_x64.Appimage.drv' failed with exit code 1;
       last 18 log lines:
       >
       > ***
       > In order to install PureRef, you must first comply to their license and contribution amount.
       > You may choose any amount, even free (select Custom and change the amount to $0).
       >
       > 1. Go to https://pureref.com/download.php?forcePlatform=linux
       > 2. Select Linux and choose Portable in the dropdown
       > 3. Enter a contribution amount
       > 4. Click the Download button
       >
       > Once you have downloaded the file, please use the following
       > commands then re-run the installation:
       >
       > cd ~/Downloads
       > nix-prefetch-url file://$PWD/PureRef-2.0.3_x64.Appimage
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/fmnfx6qijm1qlghzimp5sqqfv6ssj8fb-PureRef-2.0.3_x64.Appimage.drv'.
```


Example with binary prefetched:
```
$ nix-prefetch-url file://$PWD/PureRef-2.0.3_x64.Appimage
path is '/nix/store/7ssg4wvl0jls9hclnbvsqag6i9pb82f9-PureRef-2.0.3_x64.Appimage'
1wrm81l5gg6b4gjsl74q2hhfdxigp85064dcm2bgarmczmq7a96j


$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A pureref
these 6 derivations will be built:
  /nix/store/93vii1wzn1yf0kcp7bqzj0nwf7n3w9cv-pureref-2.0.3-extracted.drv
  /nix/store/s006blricgar8z1vcjifbadq7zvh1zyj-pureref-2.0.3-usr-target.drv

... REDACTED ...

building '/nix/store/fv7mgb3dbms52gc80bvb6lm6mdrx5qbm-pureref-2.0.3-fhs.drv'...
/nix/store/hfw02s2659b2hizcdgw4nx4jgl1srbmz-pureref-2.0.3-fhs /build
/nix/store/hfw02s2659b2hizcdgw4nx4jgl1srbmz-pureref-2.0.3-fhs/usr /nix/store/hfw02s2659b2hizcdgw4nx4jgl1srbmz-pureref-2.0.3-fhs /build
/nix/store/hfw02s2659b2hizcdgw4nx4jgl1srbmz-pureref-2.0.3-fhs /build
building '/nix/store/q62vxakw01c3k6qw514krrg4cdd8187q-pureref-2.0.3-bwrap.drv'...
building '/nix/store/gxpzvcf6bfs7vqdlfraqdv491y4j3qaj-pureref-2.0.3.drv'...
/nix/store/wbycjslq4c10r1bwxma9s9qzb8nfcc7a-pureref-2.0.3
```
