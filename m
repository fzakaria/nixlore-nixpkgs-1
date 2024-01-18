From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpaper: 0.5.0 -> 0.6.0
Date: Thu, 18 Jan 2024 20:50:18 +0000
Message-ID: <278364.c1899183915@nixpkgs.nixlore.dev>
In-Reply-To: <278364@nixpkgs.nixlore.dev>
References: <278364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278364#issuecomment-1899183915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however, the aarch64-linux build is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.278364&attempt_id=50b4a72f-6e40-4597-bbe4-3dfcc1424c92)
>
> ```
> /nix/store/wjkn3fmykn68rbpnamj9kzgw263xcga2-binutils-2.40/bin/ld: /nix/store/hddv2aciqs8k8pza6nsrhxki3ri60n1p-hyprlang-0.2.1/lib/libhyprlang.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace_cold(char*, unsigned long, char const*, unsigned long, unsigned long)@GLIBCXX_3.4.31'
> ```
i think this link error is due to using gcc13 for libhyprlang but hyprpaper is gcc12 on aarch64-linux, so you'll have to add the gcc13stdev to hyprpaper in all-packages.nix too.

[edit] looks like https://github.com/NixOS/nixpkgs/pull/272674 is in [staging-next](https://github.com/NixOS/nixpkgs/pull/281828), so whenever that merges in to master  (1 month?) gcc13 will be the default for aarch64-linux as well.
