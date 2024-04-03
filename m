From: "correabuscar" <correabuscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Wed, 03 Apr 2024 17:05:08 +0000
Message-ID: <300055.c2035131066@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2035131066
X-GitHub-Login: correabuscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 in reply

[to above](https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034546410)
> > Another quick mitigation without mass rebuild is to pin Nixpkgs
>
> For people that want to update xz without doing mass-rebuild while still getting the very latest nixpkgs, I would expect something like this to work (not tested):
>
> ```
>   system.replaceRuntimeDependencies = [({
>     original = pkgs.xz;
>     replacement = pkgs.xz.overrideAttrs (rec {
>       # put any version you like
>       version = "5.4.6";
>       src = fetchgit {
>         url = "https://git.tukaani.org/xz.git";
>         rev = "v${version}";
>         hash = "sha256-uMUwR1I42R4hip5bJ1KOBKLZd9bb683z7xKeyB3M1Qg=";
>       };
>     });
>   })];
> ```
I put the following in `/etc/nixos/configuration.nix`:
```nix
    #initially from: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034546410
    system.replaceRuntimeDependencies = [({
        original = pkgs.xz;
        replacement = pkgs.xz.overrideAttrs (finalAttrs: prevAttrs: {
        #(rec {
            version = "5.4.6";
            src = pkgs.fetchurl {
            url = with finalAttrs;
            # The original URL has been taken down.
            # "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.bz2";
            "mirror://sourceforge/lzmautils/xz-5.4.6.tar.bz2";
            sha256 = "sha256-kThRsnTo4dMXgeyUnxwj6NvPDs9uc6JDbcIXad0+b0k=";
            };

#Can't use this due to no Makefile or something like that:                                                
#            src = pkgs.fetchgit {
#            url = "https://git.tukaani.org/xz.git";
#            rev = "v${finalAttrs.version}";
#            hash = "sha256-uMUwR1I42R4hip5bJ1KOBKLZd9bb683z7xKeyB3M1Qg=";
#            };
            });
        })];
```
(note that I can use `${finalAttrs.version}` in the `url` instead, and/or can use `rec` instead of `finalAttrs: prevAttrs:`, it won't change anything, I just tried it with hardcoded `5.4.6` last time to be sure)

It did something for 3 minutes after `# nixos-rebuild switch` the first time I tried it, but how do I know it worked?
```
$ nix-store --query --tree  /nix/var/nix/profiles/system |grep -- "-xz-5"
│   └───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0
│       └───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/gc63f7dkfvmpd0cnalj3nwrk7i8xpbmq-xz-5.4.6-bin
│   │   │   └───/nix/store/ablizbhgzblclxdqkh6d26b14s8dqnk0-xz-5.4.6
│   │   │       └───/nix/store/ablizbhgzblclxdqkh6d26b14s8dqnk0-xz-5.4.6 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   └───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   ├───/nix/store/gc63f7dkfvmpd0cnalj3nwrk7i8xpbmq-xz-5.4.6-bin [...]
│   │       │   │   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │       │   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │       │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │       ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   │   │   │   │   │   │   ├───/nix/store/p6iz6wa3lqwzf5nbihpv52zpp1ji9243-xz-5.6.0-bin
│   │   │   │   │   │   │   │   │   │   │   └───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   │   │   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   │   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   ├───/nix/store/5yv0177c7ip8h4591y71ac4cxaq3yx5q-xz-5.6.0-doc
│   │   │   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   ├───/nix/store/jx06mm16xjqaz90xndxa0f8r21p3bkj4-xz-5.6.0-man
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]
│   │       │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0
│   │       │   │   └───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   │   └───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   │   ├───/nix/store/s17lg0fy74ncncp62f9lz7ikzxmkp59x-xz-5.6.0-bin
│   │       │   │   │   │   └───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   │   │   │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │       │   │   ├───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0 [...]
│   │   ├───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0 [...]

```
```
[user@vbox1:~]$ nix why-depends /nix/var/nix/profiles/system /nix/store/ablizbhgzblclxdqkh6d26b14s8dqnk0-xz-5.4.6
/nix/store/r0hag18xw29j50ad583rdlxnww1nznnv-nixos-system-vbox1-24.05.git.b1ee0bf6e321
└───/nix/store/3gzm0idhr13acb9y478v61kfw9dn4izq-system-path
    └───/nix/store/gc63f7dkfvmpd0cnalj3nwrk7i8xpbmq-xz-5.4.6-bin
        └───/nix/store/ablizbhgzblclxdqkh6d26b14s8dqnk0-xz-5.4.6

[user@vbox1:~]$ nix why-depends /nix/var/nix/profiles/system /nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0
/nix/store/r0hag18xw29j50ad583rdlxnww1nznnv-nixos-system-vbox1-24.05.git.b1ee0bf6e321
└───/nix/store/378ggrc57vcc9sm8yq50sjcidpp3h9yz-etc
    └───/nix/store/6rzqrphrav3x5fb5r2g6zvv5bgd3hpk2-etc-alsa-conf.d-49-pipewire-modules.conf
        └───/nix/store/nh420baz2jmflgnwl5x72ncjqzqa398q-pipewire-1.0.3
            └───/nix/store/0grf56m46f34q0fs5z0a7ramng46zbcy-ffmpeg-headless-6.1-lib
                └───/nix/store/zg5z7q9gmwrfpkbzxlcq4gvbv2lwa7r2-xz-5.6.0

[user@vbox1:~]$ nix why-depends /nix/var/nix/profiles/system /nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0
/nix/store/r0hag18xw29j50ad583rdlxnww1nznnv-nixos-system-vbox1-24.05.git.b1ee0bf6e321
└───/nix/store/9a25lb7iy59k40xzl44zj278d7dkfzmm-systemd-255.2
    └───/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0
```
Thanks.
