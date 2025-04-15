From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Tue, 15 Apr 2025 12:52:44 +0000
Message-ID: <398783.c2804953580@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2804953580
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming #398828 gets merged, and with ostree and other changes on master:
```
nix-closure-thingy ❯ ./closure.py libsoup_2_4
/nix/store/zijhzkwv7kavl90a4fnyxwbl53nvm2sk-libsoup-2.74.3.drv x86_64-linux 175
/nix/store/c56f7dv1r2bjyfha9ca0bdizsd5qfad8-webkitgtk-2.48.1+abi=4.0.drv x86_64-linux 81
/nix/store/lihhl92ca3qf19wsvgldl7gzibk2n5gc-dleyna-server-0.7.2.drv x86_64-linux 6
/nix/store/j01w9imq4d8k2lw4nmlfgnfgds0xs84r-gupnp-1.4.4.drv x86_64-linux 5
/nix/store/0m8i198clq3nbi2y3kqdi8ylpyw32sfm-timezonemap-0.4.5.1.drv x86_64-linux 5
/nix/store/7zaym41p78v8p6albcjksrb7k9spnw75-libchamplain-0.12.21.drv x86_64-linux 4
/nix/store/cscblvdppxdrd3pj4yq4l204ff7m51lf-darktable-5.0.1.drv x86_64-linux 2
/nix/store/dn4nnbacz93x8phw5a5v703r5glgi2hv-dleyna-renderer-0.7.2.drv x86_64-linux 2
/nix/store/fs4ldjrkk7860ixk171apjmzz5p0gx46-geocode-glib-3.26.4.drv x86_64-linux 2
/nix/store/prm8vfk4ahhhm3988baz369jyhyiij7y-gpauth-2.4.1.drv x86_64-linux 2
/nix/store/4p534mf37myg0ffqdj4i04n0ab8zjmmq-gssdp-1.4.1.drv x86_64-linux 2
/nix/store/jbw78kif2parn83hmgnc4g1pyak0yb8m-libepc-0.4.6.drv x86_64-linux 2
/nix/store/rv9n5s5xzhnwh6sbxi9gfi61f8gjyx4z-libgdata-0.18.1.drv x86_64-linux 2
/nix/store/9l22m38csdip6rqqyz168fb73ldg9liz-rest-0.8.1.drv x86_64-linux 2
/nix/store/vshws2mhqp5b53whqpsi620fpk4s1wz4-osm-gps-map-1.2.0.drv x86_64-linux 2
/nix/store/qnmrbzyi2gvn075sm4b7rmvdma759cpk-wingpanel-with-indicators-8.0.3.drv x86_64-linux 2
/nix/store/lykczmgghimdg8lk1rg4l4mvqgjs0i0l-surf-2.1.drv x86_64-linux 2
/nix/store/g6ysd8pjypx3qkna6bgm5j3bxb9609i9-vimb-3.7.0.drv x86_64-linux 2
```

145 of the 175 have potentially colliding libspoup, see https://termbin.com/ceze
