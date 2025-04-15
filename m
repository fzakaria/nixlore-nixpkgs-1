From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Tue, 15 Apr 2025 09:52:18 +0000
Message-ID: <398783.c2804487239@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2804487239
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-closure-thingy ❯ ./closure.py libsoup_2_4
/nix/store/f4f5sk73a9crh6cddhf25c4iv8pl9kbr-libsoup-2.74.3.drv x86_64-linux 248
/nix/store/pssagmilvv3r6fj3ilkh1n6g9ybhav2a-webkitgtk-2.48.1+abi=4.0.drv x86_64-linux 83
/nix/store/0kzj4qx0ad6wv38sxf9wg3qy78kp3k2d-libmateweather-1.28.0.drv x86_64-linux 41
/nix/store/b6gnsl0h9hxpl47gmjlp8n5gaa0sjflb-ostree-2024.10.drv x86_64-linux 28
/nix/store/cpgvay2hk47df4s9mzbhcc6kzf0zas16-dleyna-server-0.7.2.drv x86_64-linux 6
/nix/store/0zwr5azm9f2xb73w87wmjvx9dvhvmpac-gupnp-1.4.4.drv x86_64-linux 6
/nix/store/63al3ij3fclmwa42w95wp6rzlqf4yn7k-timezonemap-0.4.5.1.drv x86_64-linux 5
/nix/store/mchyayw7wh6jv2s2dfwh02rmwd2cr4qz-libchamplain-0.12.21.drv x86_64-linux 4
/nix/store/pyydc4r1w0ahc9b2j2sk9qfrxbivxr6s-darktable-5.0.1.drv x86_64-linux 2
/nix/store/zxlja6qjbafa4lxyrg5kaxkjnzvw4ppn-dleyna-renderer-0.7.2.drv x86_64-linux 2
/nix/store/jabwyk1nbkw06mk8gkyi3wshhic0r04b-geocode-glib-3.26.4.drv x86_64-linux 2
/nix/store/lv4jr9rwvjdz2h2pgzk8508qds8lz0n7-gpauth-2.4.1.drv x86_64-linux 2
/nix/store/4gn2f3dh87zax2ibyricjhqfppg16z6r-libepc-0.4.6.drv x86_64-linux 2
/nix/store/bjan5nw55anm7nfspg8zp6dfahwpg4fw-libgdata-0.18.1.drv x86_64-linux 2
/nix/store/yx8km7vq6zsbc59hj33f86kmkqa2rjca-rest-0.8.1.drv x86_64-linux 2
/nix/store/85ig65b226srw8p9nf74sjfzlmc3n55r-osm-gps-map-1.2.0.drv x86_64-linux 2
/nix/store/n1gafgjz3mscwivmiq0fhr9z7ycac5qi-ostree-2024.10.drv x86_64-linux 2
/nix/store/h20fldaiha0lcgnkngxw3iqpms7pghbz-wingpanel-with-indicators-8.0.3.drv x86_64-linux 2
/nix/store/2hdjsy8dn3958llfzi09im720pkxp456-surf-2.1.drv x86_64-linux 2
/nix/store/ckjzssfaw7x4fjicgi95da58frdghfzg-vimb-3.7.0.drv x86_64-linux 2
```
@jtojnar you fixed the ostree on master in https://github.com/NixOS/nixpkgs/pull/302813, i will fix `libmateweather` later today. It might make sense to merge 3e25744694e97205bc63cb1ca499aaae39e3b708 into `libsoup-updates` to get things like ostree, birdfont and such into the statistic.

Of these 248 packages, 186 have colliding libsoups. I am working on reducing that number still.
