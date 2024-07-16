From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.0.0 -> 2.1.1
Date: Tue, 16 Jul 2024 14:08:12 +0000
Message-ID: <324086.c2230992212@nixpkgs.nixlore.dev>
In-Reply-To: <324086@nixpkgs.nixlore.dev>
References: <324086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324086#issuecomment-2230992212
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I diff the two derivations I have (one from when this was merged which works and one from today which crashes), we can see the following changes:
```
<<< /nix/store/g1mwq39waf0y7fhbgfln5gzhqm2mb1ab-orca-slicer-2.1.1/bin/orca-slicer
>>> /nix/store/yamrh6rd1sarppwmwx9gwmina91qhl2h-orca-slicer-2.1.1/bin/orca-slicer
Version changes:
[U.]  #01  SDL2              2.30.3 -> 2.30.4
[U.]  #02  audit             3.1.2 -> 4.0
[U.]  #03  bubblewrap        0.8.0 -> 0.9.0
[U.]  #04  cryptsetup        2.7.1 -> 2.7.3
[U.]  #05  flite             2.2 -> 2.2-lib
[U.]  #06  fribidi           1.0.13 -> 1.0.14
[U*]  #07  glib              2.80.2 -> 2.80.3
[U.]  #08  hwdata            0.382 -> 0.383
[U.]  #09  icu4c             73.2 -> 74.2
[U.]  #10  libapparmor       3.1.7 -> 4.0.1
[U.]  #11  libass            0.17.1 -> 0.17.2
[U.]  #12  libbpf            1.4.2 -> 1.4.3
[U.]  #13  libcamera         0.2.0 -> 0.3.0
[U.]  #14  libdrm            2.4.120 -> 2.4.121
[U.]  #15  libopenmpt        0.7.7 -> 0.7.8
[U.]  #16  libvpx            1.14.0 -> 1.14.1
[U.]  #17  libxslt           1.1.39 -> 1.1.41
[U.]  #18  lz4               1.9.4 -> 1.9.4-lib
[U*]  #19  mesa              24.1.1, 24.1.1-osmesa -> 24.1.2, 24.1.2-osmesa
[U.]  #20  nettle            3.9.1 -> 3.10
[U.]  #21  nuspell           5.1.4-lib -> 5.1.6-lib
[U*]  #22  openssl           3.0.13 -> 3.0.14
[U.]  #23  pcre2             10.43 -> 10.44
[U.]  #24  pipewire          1.0.7 -> 1.2.0
[U.]  #25  python3           3.11.9 -> 3.12.4
[U.]  #26  xkeyboard-config  2.41 -> 2.42
[U.]  #27  xz                5.4.6, 5.4.6-bin -> 5.6.2, 5.6.2-bin
Removed packages:
[R.]  #1  libGL  1.7.0, 1.7.0-dev
Closure size: 354 -> 352 (352 paths added, 354 paths removed, delta -2, disk usage +6.0MiB).
```
One of those dependencies must be the cause or strongly related.
