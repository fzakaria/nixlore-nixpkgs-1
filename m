From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caffeine-ng segmentation faults after some time
Date: Sat, 04 Jan 2025 14:27:31 +0000
Message-ID: <364077.c2571319204@nixpkgs.nixlore.dev>
In-Reply-To: <364077@nixpkgs.nixlore.dev>
References: <364077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364077#issuecomment-2571319204
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After going through `dmesg`, I noticed something:
```
[  459.882219] c[2433]: segfault at 18 ip 00007f13167ad7b3 sp 00007ffc7ac37878 error 4 in _ctypes.cpython-312-x86_64-linux-gnu.so[a7b3,7f13167aa000+12000] likely on CPU 4 (core 2, socket 0)
[  459.882260] Code: 10 74 18 b8 40 00 00 00 0f b7 f6 89 c1 01 d6 29 d0 29 f1 48 d3 e7 89 c1 48 d3 ef e9 d7 cf ff ff 0f 1f 80 00 00 00 00 48 89 f2 <8b> 3f 48 c1 fa 10 74 16 b8 20 00 00 00 0f b7 f6 89 c1 01 d6 29 d0
```
It seems the issue arises from Python itself.
