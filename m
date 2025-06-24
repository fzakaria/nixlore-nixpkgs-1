From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 2.3.6 -> 2.3.7
Date: Tue, 24 Jun 2025 13:37:34 +0000
Message-ID: <419511.c3000534009@nixpkgs.nixlore.dev>
In-Reply-To: <419511@nixpkgs.nixlore.dev>
References: <419511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419511#issuecomment-3000534009
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419511`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- rstudio-server
- rstudioServerWrapper
- windmill

  :white_check_mark: 20 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto

Rstuido has a gcc build error
```
c/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
       > include/boost/multi_index/detail/seq_index_node.hpp:61:23: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
       > In file included from include/boost/regex/v5/regex.hpp:67,
       >                  from include/boost/regex.hpp:34,
       >                  from /build/source/src/cpp/core/include/core/HtmlUtils.hpp:21,
       >                  from /build/source/src/cpp/session/include/session/SessionModuleContext.hpp:31:
       > In member function 'bool boost::regex_token_iterator_implementation<BidirectionalIterator, charT, traits>::next() [with BidirectionalIterator = __gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> >; charT = char; traits = boost::regex_traits<char>]',
       >     inlined from 'boost::regex_token_iterator<BidirectionalIterator, charT, traits>& boost::regex_token_iterator<BidirectionalIterator, charT, traits>::operator++() [with BidirectionalIterator = __gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> >; charT = char; traits = boost::regex_traits<char>]' at include/boost/regex/v5/regex_token_iterator.hpp:185:26,
       >     inlined from 'rstudio::core::Version::Version(std::string)' at /build/source/src/cpp/core/include/core/Version.hpp:49:30:
       > include/boost/regex/v5/regex_token_iterator.hpp:92:10: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
       > make[1]: *** [CMakeFiles/Makefile2:1461: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```
windmill is failing with a panic when compiling

I'd guess these are existing failures but I've not checked
