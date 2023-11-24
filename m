From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 120 crashing on WebGL on NixOS 23.05
Date: Fri, 24 Nov 2023 12:52:51 +0000
Message-ID: <269571.c1825635986@nixpkgs.nixlore.dev>
In-Reply-To: <269571@nixpkgs.nixlore.dev>
References: <269571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269571#issuecomment-1825635986
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also apparently the problem is specific to the `nixos-23.05` branch:
```
❯ nm -D $(nix path-info github:NixOS/nixpkgs/nixos-23.05#firefox-unwrapped)/bin/.firefox-wrapped | c++filt | grep ' T std::locale'
00000000000c33c0 T std::locale::id::_M_id() const
00000000000c2950 T std::locale::name[abi:cxx11]() const
00000000000d0510 T std::locale::name() const
00000000000d4920 T std::locale::facet::_M_cow_shim(std::locale::id const*) const
00000000000f28e0 T std::locale::facet::_M_sso_shim(std::locale::id const*) const
00000000000c2ca0 T std::locale::operator==(std::locale const&) const
00000000000c55c0 T std::locale::_S_initialize()
00000000000c5560 T std::locale::_S_initialize_once()
00000000000c2df0 T std::locale::_S_normalize_category(int)
00000000000c2e60 T std::locale::facet::_S_get_c_name()
00000000000c2e30 T std::locale::facet::_S_get_c_locale()
00000000000c3ff0 T std::locale::facet::_S_clone_c_locale(__locale_struct*&)
00000000000c3f80 T std::locale::facet::_S_create_c_locale(__locale_struct*&, char const*, __locale_struct*)
00000000000c2860 T std::locale::facet::_S_initialize_once()
00000000000c3fb0 T std::locale::facet::_S_destroy_c_locale(__locale_struct*&)
00000000000c4000 T std::locale::facet::_S_lc_ctype_c_locale(__locale_struct*, char const*)
00000000000c2830 T std::locale::facet::~facet()
00000000000c2810 T std::locale::facet::~facet()
00000000000c2810 T std::locale::facet::~facet()
00000000000cf5a0 T std::locale::_Impl::_M_init_extra(std::locale::facet**)
00000000000cfdf0 T std::locale::_Impl::_M_init_extra(void*, void*, char const*, char const*)
00000000000c3b20 T std::locale::_Impl::_M_install_cache(std::locale::facet const*, unsigned long)
00000000000c3510 T std::locale::_Impl::_M_install_facet(std::locale::id const*, std::locale::facet const*)
00000000000c3a00 T std::locale::_Impl::_M_replace_facet(std::locale::_Impl const*, std::locale::id const*)
00000000000c3a50 T std::locale::_Impl::_M_replace_category(std::locale::_Impl const*, std::locale::id const* const*)
00000000000c4750 T std::locale::_Impl::_Impl(unsigned long)
00000000000c31f0 T std::locale::_Impl::_Impl(std::locale::_Impl const&, unsigned long)
00000000000c4750 T std::locale::_Impl::_Impl(unsigned long)
00000000000c31f0 T std::locale::_Impl::_Impl(std::locale::_Impl const&, unsigned long)
00000000000c2ed0 T std::locale::_Impl::~_Impl()
00000000000c2ed0 T std::locale::_Impl::~_Impl()
00000000000c57f0 T std::locale::global(std::locale const&)
00000000000c5770 T std::locale::classic()
00000000000c30c0 T std::locale::operator=(std::locale const&)
00000000000c2930 T std::locale::locale(std::locale::_Impl*)
00000000000c28f0 T std::locale::locale(std::locale const&)
00000000000c5690 T std::locale::locale()
00000000000c2930 T std::locale::locale(std::locale::_Impl*)
00000000000c28f0 T std::locale::locale(std::locale const&)
00000000000c5690 T std::locale::locale()
00000000000c3170 T std::locale::~locale()
00000000000c3170 T std::locale::~locale()

❯ nm -D $(nix path-info github:NixOS/nixpkgs/nixos-unstable#firefox-unwrapped)/bin/.firefox-wrapped | c++filt | grep ' T std::locale' | wc -l
0
```
