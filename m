From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.2 -> 0.9.1, libaom: remove butteraugli support
Date: Fri, 09 Feb 2024 10:41:12 +0000
Message-ID: <282472.c1935693786@nixpkgs.nixlore.dev>
In-Reply-To: <282472@nixpkgs.nixlore.dev>
References: <282472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282472#issuecomment-1935693786
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what broke the build of `krita`:
```
/build/krita-5.2.2/plugins/impex/jxl/JPEGXLImport.cpp:514:55: error: cannot convert 'std::nullptr_t' to 'JxlColorProfileTarget'
  514 |                                                       nullptr,
      |                                                       ^~~~~~~
      |                                                       |
      |                                                       std::nullptr_t
```
https://hydra.nixos.org/build/248773601#tabs-buildsteps

/cc krita maintainers: @abbradar, @sifmelcara, @nek0  and the PR https://github.com/NixOS/nixpkgs/pull/285983
