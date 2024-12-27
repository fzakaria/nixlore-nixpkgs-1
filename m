From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 01:09:25 +0000
Message-ID: <368404.c2563209028@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563209028
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime closure includes all the zig sources:

```
$ nix path-info --recursive ./result
[...]
/nix/store/8pgw0b3ymk014c1v7l5pc9ymj4dfd6nx-freetype
/nix/store/9bgzradqy1346lcj56d32mfcdjyinjk6-oniguruma
/nix/store/az6rd4gxwskz4y6l94cm0axgn5bks3wa-glfw
/nix/store/b2wn0akxsjr3g5gx3yzahmgj588q44mp-vaxis
/nix/store/c1qpqqm0m13mblz3f33saa27sxxd3m1x-wuffs
/nix/store/d6h0qkxnq0abkg7483c7x66b8sappdyd-z2d
/nix/store/dpqgcdf9nc4jn0dwbxbvy1vqvfyl77sa-vulkan_headers
/nix/store/dr9nnmiawcanp8wr7p99jdyb41yxfw3a-highway
/nix/store/f5zs2lbbx451slw0h91dlgldfv3cr63v-utfcpp
/nix/store/fl90p12n0yxvkhhn2kfhirhc320lgxpk-wayland_headers
/nix/store/gj6v5dbyacy8z9ph5llmagmf128vdl1x-iterm2_themes
/nix/store/h4n0xbm6dg132v7g0v3zq9g8qvrmclmr-ghostty-1.0.0-terminfo
/nix/store/h991k3x95mmig7i993dfyibbmiqn094p-fontconfig
/nix/store/hs1vqpyyw2xg04jpy7y21127iw1sjyyz-zigimg
/nix/store/ilx7scnpgxycfmj6cq5qf31spyykma84-libpng
/nix/store/q6jsp14xjmk08zqf8gg9hfc95448sghc-harfbuzz
/nix/store/qb3f9gd22c2sbp00ng1fpk7hmfk23wvm-zig_objc
/nix/store/qp1m1zci2n60idvv79sblq82lml18l6g-imgui
/nix/store/wa8zy9z7ngwn9mzhjpqxy1260dzngczj-glslang
/nix/store/xbwlxzyyzha763mz231bia72ybnzmbbc-mach_glfw
/nix/store/xk13b5q3c3x7rh1rqm355zf0y1zdgm9p-libxev
/nix/store/xwnpf0q80wijjnn4s7sk82syxdfzqhzh-zlib
/nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0
/nix/store/w6skm2pz5dc6dk8w2g92hl2jd2q2yc49-oniguruma-6.9.9-lib
/nix/store/wqnzn50w9kflabjlnm8m3sm8k5kbwgf5-ghostty-1.0.0-shell_integration
/nix/store/xgfyyyxxpq5x6rd15w2xigwzdiv10gni-ghostty-1.0.0
```

Would be nice if we could get rid of those references. There seems to be a reference in the binary to `/nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0/1220bc6b9daceaf7c8c60f3c3998058045ba0c5c5f48ae255ff97776d9cd8bfc6402/imgui_demo.cpp`. I think we should be able remove this without causing issues using `removeReferencesTo`.

Here is the fix, feel free to squash into your init commit: https://github.com/jcollie/nixpkgs/compare/ghostty-init-1.0.0...fpletz:nixpkgs:pr/368404/remove-zig-src-refs
