From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.zstd: 0.1.0 -> 0.1.1
Date: Sun, 24 Dec 2023 01:57:53 +0000
Message-ID: <271522.c1868412798@nixpkgs.nixlore.dev>
In-Reply-To: <271522@nixpkgs.nixlore.dev>
References: <271522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271522#issuecomment-1868412798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 can you merge this PR?

On master the module fails to build with 

```
nginx> /nix/store/a0admvrz1kx62hlf8hd6ain16f6r9nbv-zstd/filter/ngx_http_zstd_filter_module.c: In function 'ngx_http_zstd_filter_create_cstream':
nginx> /nix/store/a0admvrz1kx62hlf8hd6ain16f6r9nbv-zstd/filter/ngx_http_zstd_filter_module.c:606:9: error: 'ZSTD_initCStream_usingCDict' is deprecated []
nginx>   606 |         rc = ZSTD_initCStream_usingCDict(cstream, zlcf->dict);
nginx>       |         ^~
nginx> In file included from /nix/store/a0admvrz1kx62hlf8hd6ain16f6r9nbv-zstd/filter/ngx_http_zstd_filter_module.c:11:
nginx> /nix/store/5zpz4s4j1dya4yhni28cv2gxcjqv3cks-zstd-1.5.5-dev/include/zstd.h:2530:8: note: declared here
nginx>  2530 | size_t ZSTD_initCStream_usingCDict(ZSTD_CStream* zcs, const ZSTD_CDict* cdict);
nginx>       |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~
nginx> cc1: all warnings being treated as errors
```
