From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.zlib: fix build
Date: Fri, 23 Feb 2024 22:02:43 +0000
Message-ID: <289283.r1899011838@nixpkgs.nixlore.dev>
In-Reply-To: <289283@nixpkgs.nixlore.dev>
References: <289283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289283#pullrequestreview-1899011838
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build works, and I tested the functionality with a built-in demo.
```r
compressed_data <- memCompress(charToRaw(paste0(rep("This is an example string. It contains more than just 'hello, world!'", 1000), collapse = ", ")))
decompressor <- zlib$decompressobj(zlib$MAX_WBITS)
rawToChar(c(decompressor$decompress(compressed_data[1:300]), decompressor$flush()))
# (...)
# ...ains more than just 'hello, world!', This is an exa"
```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
