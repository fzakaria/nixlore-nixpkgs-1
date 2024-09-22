From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.9.2 -> 0.10
Date: Sun, 22 Sep 2024 06:50:00 +0000
Message-ID: <343282.c2365581990@nixpkgs.nixlore.dev>
In-Reply-To: <343282@nixpkgs.nixlore.dev>
References: <343282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343282#issuecomment-2365581990
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break on Darwin (or rather, I believe, clang);
>
> ```
>    > clang++ -DHAVE_CONFIG_H -I. -I..   -I/nix/store/2n1l91hj91dxxqp64szkaqxdrp7lmkcw-icu4c-74.2-dev/include -I/nix/store/in244r8shj8kldyx6d7jf036q9d0n5vb-libmpdclient-2.22/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/iy590iz2lw27b3fg4k8l9m4p0b6aj91a-ncurses-6.4.20221231-dev/include -I/nix/store/g4zbipp4xgqynsss9sb068hm2khp7jij-curl-8.9.1-dev/include -I/nix/store/nh3k3nvcf59z55ibss2yn82bys976577-taglib-1.13.1/include -I/nix/store/nh3k3nvcf59z55ibss2yn82bys976577-taglib-1.13.1/include/taglib  -g -O2 -flto -ftree-vectorize -ffast-math -std=c++20 -Wall -Wextra -Wshadow -Wimplicit-fallthrough -c -o title.o title.cpp
>    > In file included from song_list.cpp:21:
>    > ./helpers/song_iterator_maker.h:49:14: error: no template named 'result_of' in namespace 'std'; did you mean 'boost::result_of'?
>    >                   typename std::result_of<Extractor(typename IteratorT::reference)>::type,
>    >                            ^~~~~~~~~~~~~~
>    >                            boost::result_of
>    > include/boost/utility/result_of.hpp:72:29: note: 'boost::result_of' declared here
>    > template<typename F> struct result_of;
>    >                             ^
>    > In file included from song_list.cpp:21:
>    > ./helpers/song_iterator_maker.h:63:14: error: no template named 'result_of' in namespace 'std'; did you mean 'boost::result_of'?
>    >                   typename std::result_of<Extractor(typename ConstIteratorT::reference)>::type,
>    >                            ^~~~~~~~~~~~~~
>    >                            boost::result_of
>    > include/boost/utility/result_of.hpp:72:29: note: 'boost::result_of' declared here
>    > template<typename F> struct result_of;
>    >                             ^
> ```
>
> Maybe we can set `-std=c++17` or something to force a version below c++20, or patch the source?

@felixalbrigtsen Updated
Sorry for my carelessness.I have no darwin device,and I made a small test.[Github Action](https://github.com/qwqawawow/nixpkgs-test/actions/runs/10978891504)
Thank you very much.Feel free to guide me.
