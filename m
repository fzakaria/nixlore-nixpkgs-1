From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 25.1 -> 26.0
Date: Thu, 07 Dec 2023 07:19:35 +0000
Message-ID: <272548.c1844800715@nixpkgs.nixlore.dev>
In-Reply-To: <272548@nixpkgs.nixlore.dev>
References: <272548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272548#issuecomment-1844800715
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember running into

```
  CXX      libbitcoin_node_a-blockencodings.o
In file included from blockencodings.cpp:15:
In file included from ./txmempool.h:9:
In file included from ./coins.h:10:
In file included from ./core_memusage.h:10:
In file included from ./memusage.h:10:
./support/allocators/pool.h:161:27: error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
        void* storage = ::operator new (m_chunk_size_bytes, std::align_val_t{ELEM_ALIGN_BYTES});
                          ^
./support/allocators/pool.h:161:27: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
./support/allocators/pool.h:204:15: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
            ::operator delete ((void*)chunk, std::align_val_t{ELEM_ALIGN_BYTES});
              ^
./support/allocators/pool.h:204:15: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
./support/allocators/pool.h:235:18: error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
        return ::operator new (bytes, std::align_val_t{alignment});
                 ^
./support/allocators/pool.h:235:18: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
./support/allocators/pool.h:250:15: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
            ::operator delete (p, std::align_val_t{alignment});
              ^
./support/allocators/pool.h:250:15: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
4 errors generated.
```

on a local x86_64-darwin machine the other day, too. I think it's an issue with NixOS clang - though I haven't looked into it any deeper.
