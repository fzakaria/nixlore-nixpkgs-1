From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix webkit2gtk
Date: Thu, 28 Nov 2024 11:54:36 +0000
Message-ID: <358948.c2505943724@nixpkgs.nixlore.dev>
In-Reply-To: <358948@nixpkgs.nixlore.dev>
References: <358948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358948#issuecomment-2505943724
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build work but have other issue is : 

```
./result/bin/orca-slicer
(process:217297): libsoup-ERROR **: 08:37:22.425: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
fish: Job 1, './result/bin/orca-slicer' terminated by signal SIGTRAP
```

```
ldd ./result/bin/.orca-slicer-wrapped | grep -i soup
    libsoup-3.0.so.0 => /nix/store/vmsggid85874ml3nhjz07i2dz30qjs3h-libsoup-3.6.0/lib/libsoup-3.0.so.0 (0x00007f357f423000)
    libsoup-2.4.so.1 => /nix/store/wqjfrwyl7y1g8vhlkj454xm9kaljipxf-libsoup-2.74.3/lib/libsoup-2.4.so.1 (0x00007f3579c7a000)
```

We need to add a simple test for test that is `orca-slicer --version`
