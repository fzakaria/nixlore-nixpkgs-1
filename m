From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_3: 3.2.4 -> 3.3.0
Date: Thu, 17 Oct 2024 05:46:40 +0000
Message-ID: <346060.c2418554407@nixpkgs.nixlore.dev>
In-Reply-To: <346060@nixpkgs.nixlore.dev>
References: <346060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346060#issuecomment-2418554407
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected a libjxl test failure here:

```
2779/8286 Test #2788: CodecTest.TestRoundTrip ....................................................................................................................................................................................................................................................................................................................................................................................................................................................................................***Failed    0.09 sec
Running main() from /build/source/googletest/src/gtest_main.cc
Note: Google Test filter = CodecTest.TestRoundTrip
[==========] Running 1 test from 1 test suite.
[----------] Global test environment set-up.
[----------] 1 test from CodecTest
[ RUN      ] CodecTest.TestRoundTrip
Codec .png bps:4 gr:0 al:0 be: 0 ec: 0
Codec .png bps:4 gr:0 al:0 be: 1 ec: 0
Codec .png bps:4 gr:0 al:1 be: 0 ec: 0
Codec .png bps:4 gr:0 al:1 be: 1 ec: 0
Codec .png bps:4 gr:1 al:0 be: 0 ec: 0
Codec .png bps:4 gr:1 al:0 be: 1 ec: 0
Codec .png bps:4 gr:1 al:1 be: 0 ec: 0
Codec .png bps:4 gr:1 al:1 be: 1 ec: 0
Codec .png bps:8 gr:0 al:0 be: 0 ec: 0
Codec .png bps:8 gr:0 al:0 be: 1 ec: 0
Codec .png bps:8 gr:0 al:1 be: 0 ec: 0
Codec .png bps:8 gr:0 al:1 be: 1 ec: 0
Codec .png bps:8 gr:1 al:0 be: 0 ec: 0
Codec .png bps:8 gr:1 al:0 be: 1 ec: 0
Codec .png bps:8 gr:1 al:1 be: 0 ec: 0
Codec .png bps:8 gr:1 al:1 be: 1 ec: 0
Codec .png bps:10 gr:0 al:0 be: 0 ec: 0
Codec .png bps:10 gr:0 al:0 be: 1 ec: 0
Codec .png bps:10 gr:0 al:1 be: 0 ec: 0
Codec .png bps:10 gr:0 al:1 be: 1 ec: 0
Codec .png bps:10 gr:1 al:0 be: 0 ec: 0
Codec .png bps:10 gr:1 al:0 be: 1 ec: 0
Codec .png bps:10 gr:1 al:1 be: 0 ec: 0
Codec .png bps:10 gr:1 al:1 be: 1 ec: 0
Codec .png bps:12 gr:0 al:0 be: 0 ec: 0
Codec .png bps:12 gr:0 al:0 be: 1 ec: 0
Codec .png bps:12 gr:0 al:1 be: 0 ec: 0
Codec .png bps:12 gr:0 al:1 be: 1 ec: 0
Codec .png bps:12 gr:1 al:0 be: 0 ec: 0
Codec .png bps:12 gr:1 al:0 be: 1 ec: 0
Codec .png bps:12 gr:1 al:1 be: 0 ec: 0
Codec .png bps:12 gr:1 al:1 be: 1 ec: 0
Codec .png bps:16 gr:0 al:0 be: 0 ec: 0
Codec .png bps:16 gr:0 al:0 be: 1 ec: 0
Codec .png bps:16 gr:0 al:1 be: 0 ec: 0
Codec .png bps:16 gr:0 al:1 be: 1 ec: 0
Codec .png bps:16 gr:1 al:0 be: 0 ec: 0
Codec .png bps:16 gr:1 al:0 be: 1 ec: 0
Codec .png bps:16 gr:1 al:1 be: 0 ec: 0
Codec .png bps:16 gr:1 al:1 be: 1 ec: 0
Codec .ppm bps:4 gr:0 al:0 be: 1 ec: 0
Codec .pam bps:4 gr:0 al:1 be: 1 ec: 0
Codec .pam bps:4 gr:0 al:1 be: 1 ec: 1
Codec .pgm bps:4 gr:1 al:0 be: 1 ec: 0
Codec .pam bps:4 gr:1 al:1 be: 1 ec: 0
Codec .pam bps:4 gr:1 al:1 be: 1 ec: 1
Codec .ppm bps:8 gr:0 al:0 be: 1 ec: 0
Codec .pam bps:8 gr:0 al:1 be: 1 ec: 0
Codec .pam bps:8 gr:0 al:1 be: 1 ec: 1
Codec .pgm bps:8 gr:1 al:0 be: 1 ec: 0
Codec .pam bps:8 gr:1 al:1 be: 1 ec: 0
Codec .pam bps:8 gr:1 al:1 be: 1 ec: 1
Codec .ppm bps:10 gr:0 al:0 be: 1 ec: 0
Codec .pam bps:10 gr:0 al:1 be: 1 ec: 0
Codec .pam bps:10 gr:0 al:1 be: 1 ec: 1
Codec .pgm bps:10 gr:1 al:0 be: 1 ec: 0
Codec .pam bps:10 gr:1 al:1 be: 1 ec: 0
Codec .pam bps:10 gr:1 al:1 be: 1 ec: 1
Codec .ppm bps:12 gr:0 al:0 be: 1 ec: 0
Codec .pam bps:12 gr:0 al:1 be: 1 ec: 0
Codec .pam bps:12 gr:0 al:1 be: 1 ec: 1
Codec .pgm bps:12 gr:1 al:0 be: 1 ec: 0
Codec .pam bps:12 gr:1 al:1 be: 1 ec: 0
Codec .pam bps:12 gr:1 al:1 be: 1 ec: 1
Codec .ppm bps:16 gr:0 al:0 be: 1 ec: 0
Codec .pam bps:16 gr:0 al:1 be: 1 ec: 0
Codec .pam bps:16 gr:0 al:1 be: 1 ec: 1
Codec .pgm bps:16 gr:1 al:0 be: 1 ec: 0
Codec .pam bps:16 gr:1 al:1 be: 1 ec: 0
Codec .pam bps:16 gr:1 al:1 be: 1 ec: 1
Codec .pfm bps:32 gr:0 al:0 be: 0 ec: 0
Codec .pfm bps:32 gr:1 al:0 be: 0 ec: 0
Codec .pgx bps:8 gr:1 al:0 be: 0 ec: 0
Codec .pgx bps:8 gr:1 al:0 be: 1 ec: 0
Codec .pgx bps:16 gr:1 al:0 be: 0 ec: 0
Codec .pgx bps:16 gr:1 al:0 be: 1 ec: 0
Codec .exr bps:32 gr:0 al:0 be: 0 ec: 0
./lib/extras/codec_test.cc:280: Failure
Value of: DecodeBytes(Bytes(encoded.bitstreams[0]), color_hints, &ppf_out)
  Actual: false
Expected: true

Codec .exr bps:32 gr:0 al:0 be: 1 ec: 0
./lib/extras/codec_test.cc:280: Failure
Value of: DecodeBytes(Bytes(encoded.bitstreams[0]), color_hints, &ppf_out)
  Actual: false
Expected: true

Codec .exr bps:32 gr:0 al:1 be: 0 ec: 0
./lib/extras/codec_test.cc:280: Failure
Value of: DecodeBytes(Bytes(encoded.bitstreams[0]), color_hints, &ppf_out)
  Actual: false
Expected: true

Codec .exr bps:32 gr:0 al:1 be: 1 ec: 0
./lib/extras/codec_test.cc:280: Failure
Value of: DecodeBytes(Bytes(encoded.bitstreams[0]), color_hints, &ppf_out)
  Actual: false
Expected: true

Codec .jpg bps:8 gr:0 al:0 be: 0 ec: 0
Codec .jpg bps:8 gr:0 al:0 be: 1 ec: 0
Codec .jpg bps:8 gr:1 al:0 be: 0 ec: 0
Codec .jpg bps:8 gr:1 al:0 be: 1 ec: 0
[  FAILED  ] CodecTest.TestRoundTrip (6 ms)
[----------] 1 test from CodecTest (6 ms total)

[----------] Global test environment tear-down
[==========] 1 test from 1 test suite ran. (6 ms total)
[  PASSED  ] 0 tests.
[  FAILED  ] 1 test, listed below:
[  FAILED  ] CodecTest.TestRoundTrip

 1 FAILED TEST
```
