From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lixPackageSets.lix_2_92.lix on x86_64-darwin
Date: Sun, 27 Apr 2025 05:58:09 +0000
Message-ID: <402173.c2833185334@nixpkgs.nixlore.dev>
In-Reply-To: <402173@nixpkgs.nixlore.dev>
References: <402173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402173#issuecomment-2833185334
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Lix side we think this is a libarchive misbehaviour, though we are not sure what it is doing wrong.

```
2025-04-07T11:00:19.9208510Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/0
2025-04-07T11:00:19.9208780Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9209290Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9210190Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9211240Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/0, where GetParam() = "bzip2" (0 ms)
2025-04-07T11:00:19.9211900Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/1
2025-04-07T11:00:19.9212170Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9212700Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9213380Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9214490Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/1, where GetParam() = "compress" (0 ms)
2025-04-07T11:00:19.9215210Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/2
2025-04-07T11:00:19.9215490Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9216000Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9216870Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9218220Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/2, where GetParam() = "gzip" (0 ms)
2025-04-07T11:00:19.9218940Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/3
2025-04-07T11:00:19.9219210Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9219740Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9220420Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9221430Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/3, where GetParam() = "lzip" (0 ms)
2025-04-07T11:00:19.9222050Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/4
2025-04-07T11:00:19.9222300Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9222830Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9223510Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9224520Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/4, where GetParam() = "lzma" (0 ms)
2025-04-07T11:00:19.9225140Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/5
2025-04-07T11:00:19.9225390Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9225900Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9226580Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9227610Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/5, where GetParam() = "xz" (0 ms)
2025-04-07T11:00:19.9228240Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/6
2025-04-07T11:00:19.9228500Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9229360Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9230040Z lix>   Actual: it throws nix::CompressionError with description "error: input compression not recognized".
2025-04-07T11:00:19.9231060Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/6, where GetParam() = "zstd" (0 ms)
2025-04-07T11:00:19.9231680Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/7
2025-04-07T11:00:19.9231930Z lix> ../tests/unit/libutil/compression.cc:138: Failure
2025-04-07T11:00:19.9232450Z lix> Expected: decompress(param, bogus) throws an exception of type CompressionError.
2025-04-07T11:00:19.9233170Z lix>   Actual: it throws nix::CompressionError with description "error: error while decompressing brotli file".
2025-04-07T11:00:19.9234170Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.bogusInputDecompression/7, where GetParam() = "br" (0 ms)
2025-04-07T11:00:19.9234740Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/0
2025-04-07T11:00:19.9234900Z lix> unknown file: Failure
2025-04-07T11:00:19.9235550Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9236520Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/0, where GetParam() = "bzip2" (0 ms)
2025-04-07T11:00:19.9237090Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/1
2025-04-07T11:00:19.9237260Z lix> unknown file: Failure
2025-04-07T11:00:19.9237900Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9239070Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/1, where GetParam() = "compress" (0 ms)
2025-04-07T11:00:19.9239660Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/2
2025-04-07T11:00:19.9239820Z lix> unknown file: Failure
2025-04-07T11:00:19.9240740Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9241780Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/2, where GetParam() = "gzip" (0 ms)
2025-04-07T11:00:19.9242400Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/3
2025-04-07T11:00:19.9242560Z lix> unknown file: Failure
2025-04-07T11:00:19.9243240Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9244200Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/3, where GetParam() = "lzip" (1 ms)
2025-04-07T11:00:19.9244800Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/4
2025-04-07T11:00:19.9244950Z lix> unknown file: Failure
2025-04-07T11:00:19.9245600Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9246580Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/4, where GetParam() = "lzma" (14 ms)
2025-04-07T11:00:19.9247140Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/5
2025-04-07T11:00:19.9247290Z lix> unknown file: Failure
2025-04-07T11:00:19.9247940Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9248870Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/5, where GetParam() = "xz" (5 ms)
2025-04-07T11:00:19.9249430Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/6
2025-04-07T11:00:19.9249600Z lix> unknown file: Failure
2025-04-07T11:00:19.9250240Z lix> C++ exception with description "error: input compression not recognized" thrown in the test body.
2025-04-07T11:00:19.9251550Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/6, where GetParam() = "zstd" (0 ms)
2025-04-07T11:00:19.9252130Z lix> [ RUN      ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/7
2025-04-07T11:00:19.9252290Z lix> unknown file: Failure
2025-04-07T11:00:19.9252970Z lix> C++ exception with description "error: error while decompressing brotli file" thrown in the test body.
2025-04-07T11:00:19.9253910Z lix> [  FAILED  ] compressionNonNull/PerTypeNonNullCompressionTest.truncatedValidInput/7, where GetParam() = "br" (1 ms)
```

These are not supposed to do that! The part that really doesn't make much sense here is the *brotli* one being broken since that is our own compression code inside lix itself and we can't blame libarchive for it. I think someone should grab a copy of lix locally and update the nixpkgs pin and try to repro it in an actual dev tree with an actual debugger.

I really don't understand this bug. It seems like a serious gremlin infestation.
