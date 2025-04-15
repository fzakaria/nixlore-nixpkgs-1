From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Tue, 15 Apr 2025 19:07:38 +0000
Message-ID: <371759.c2807212477@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#issuecomment-2807212477
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all over the place. @nbraud did you really review this?
- the linked home page has little to do with the actual project: the linked homepage links a windows-only repo, without any tagged releases
- the used source repo for this package is maintained by a completely different guy.
- the tag 2.13.0 does not exist and is not a release. The latest release is 2.12.0. What was packaged here was "nightly" at the time, NOT 2.13.0 (not released yet)
- Many dependencies are likely unused, many of which unmaintained and in the process of being removed from nixpkgs. For example, `webkitgtk_4_0` and `libGLU`.

```
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/vjhj3j8l1qjslagsvsc9srqbvpijb482-libxkbcommon-1.7.0.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/95yjbzca0zmwqiwxysl8awii14163b83-libdatrie-2019-12-20.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/mnl6na0qsrmrdz9li4x45g0406f71cav-libjack2-1.9.22.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/wncjd9mhxjrd2z71khgpjc7y9dmm7bzl-pcre2-10.44.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/8yrpk64bmyp6aj455zm1n1bgg27r939b-sqlite-3.48.0.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/p7b0zbgppp0idwvcdy9mdp0z11jfjbcn-libthai-0.1.29.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/9blzbrmxi8gs1qw2p1r4k6jhkaf073fk-libsepol-3.8.1.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/q2ssaiddpsf50wb5q1s1ir8805j7c19p-libselinux-3.8.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/izz24qbd2c6j7lbv45xy987c3nz23qih-curl-8.12.1.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/0ddxv90b8hqksz3g7i09dqdhp0c1hi5x-libepoxy-1.5.10.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/dl91vs9jn09wdkam0vdvjbjvg3yr8q9r-libsysprof-capture-47.2.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/m3fgdqzkwq8iw0p8y7cx216rdjy1gl7r-webkitgtk-2.48.0+abi=4.0.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/mzx0akdlkgs1rqj06k1vwzfkqn47h99v-lerc-4.0.0.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/p57ri0mc310xn9w8j7v445agb5c9zdvh-util-linux-2.40.4.drv
/nix/store/g228ax5iw30p909p4ljhk1jaq2d6hncp-airwin2rack-2.13.0.drv has unused dependency: /nix/store/c7cfzg71jrnyby1kg9n0a98x46gbd2nk-glu-9.0.3.drv
```

There is little good reason why an audio thing would need to link against `curl`, `libselinux` and other such libraries.
