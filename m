From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Thu, 02 Jan 2025 20:11:05 +0000
Message-ID: <316266.c2568314025@nixpkgs.nixlore.dev>
In-Reply-To: <316266@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#issuecomment-2568314025
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails on x64 Linux. Note that ofborg (and my build) are done by first merging the PR on current master. To reproduce the failure you need to rebase your branch on master.
>
> ```
> FAILED: scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/external/stb_image.cpp.o
> /nix/store/xj72byimwa4w92f9vlrg921qdprr01vl-gcc-wrapper-14-20241116/bin/g++ -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_IOSTREAMS_DYN_LINK -DBOOST_IOSTREAMS_NO_LIB -DBOOST_JSON_DYN_LINK -DBOOST_JSON_NO_LIB -DBOOST_TIMER_DYN_LINK ->
> In file included from /build/source/scwx-qt/source/scwx/qt/external/stb_image.cpp:14:
> /build/source/external/stb/stb_image.h: In function 'int stbi__parse_png_file(stbi__png*, int, int)':
> /build/source/external/stb/stb_image.h:5166:56: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
>  5166 |                   for (k = 0; k < s->img_n; ++k) tc[k] = (stbi_uc)(stbi__get16be(s) & 255) * stbi__depth_scale_table[z->depth]; // non 8-bit images will be larger
>       |                                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> /build/source/external/stb/stb_image.h:5082:25: note: at offset 3 into destination object 'tc' of size 3
>  5082 |    stbi_uc has_trans=0, tc[3]={0};
>       |                         ^~
> cc1plus: all warnings being treated as errors
> ```
It looks like this was a new warning for gcc 14 from the updated stdenv. The same warning is present in the nixpkgs `stb`, which it turns out I wasn't actually using, so I fixed that too. I added a -Wno-error flag for it and fixed another gcc 14 include issue in the tests, which I will probably upstream.

However, it looks like a recent change to geographiclib (https://github.com/NixOS/nixpkgs/commit/90b3a6a25bbdd5f0db103a76a32d37da34f58813) which split the outputs has broken the project's integration with that library. Reverting the split outputs locally fixed it, but I will still investigate how to properly use the library in this new form.
