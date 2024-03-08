From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.aws-c-cal: Fix dlopen assertion
Date: Fri, 08 Mar 2024 06:23:19 +0000
Message-ID: <294221.r1924103697@nixpkgs.nixlore.dev>
In-Reply-To: <294221@nixpkgs.nixlore.dev>
References: <294221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294221#pullrequestreview-1924103697
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

the patch: https://github.com/awslabs/aws-c-cal/commit/ee46efc3dd0cf300ff4ec89cc2d79f1b0fe1c8cb.patch

is not correct. all the added `assert_fatal(!module && xxx)` seem to have the logic reversed and causes the eval tests to [fail](https://gist.github.com/GrahamcOfBorg/b77d7728b7a3982c08c1259f240fd5a8)
```
Fatal error condition occurred in /build/source/source/unix/openssl_platform_init.c:145: !module && "Cannot read process symbols and libcrypto 1.0.2 HMAC symbols not found"
Exiting Application
################################################################################
Stack trace:
################################################################################
/nix/store/ma7qxgrx9k5r8z9kpb8k80nvd0dkjngq-aws-c-common-0.9.10/lib/libaws-c-common.so.1(aws_backtrace_print+0x5d) [0x7ffff796317d]
/nix/store/ma7qxgrx9k5r8z9kpb8k80nvd0dkjngq-aws-c-common-0.9.10/lib/libaws-c-common.so.1(aws_fatal_assert+0x49) [0x7ffff794dcc9]
/nix/store/495in53iscywh03fr5xybzwpqn1v4a1x-aws-c-cal-0.6.10/lib/libaws-c-cal.so.1.0.0(+0xaed5) [0x7ffff79afed5]
/nix/store/495in53iscywh03fr5xybzwpqn1v4a1x-aws-c-cal-0.6.10/lib/libaws-c-cal.so.1.0.0(+0xb430) [0x7ffff79b0430]
/nix/store/495in53iscywh03fr5xybzwpqn1v4a1x-aws-c-cal-0.6.10/lib/libaws-c-cal.so.1.0.0(+0xb505) [0x7ffff79b0505]
/nix/store/495in53iscywh03fr5xybzwpqn1v4a1x-aws-c-cal-0.6.10/lib/libaws-c-cal.so.1.0.0(aws_cal_library_init+0x39) [0x7ffff79ab9e9]
/nix/store/pn9javcjwbf295flzcj9jb9h3fnaq2w5-aws-c-io-0.13.36/lib/libaws-c-io.so.1.0.0(aws_io_library_init+0x28) [0x7ffff7af6c98]
/nix/store/rf2shlbbyq0rkw475hfnxyrvq738ad6k-aws-c-mqtt-0.9.10/lib/libaws-c-mqtt.so.1.0.0(aws_mqtt_library_init+0x20) [0x7ffff7c25f10]
/nix/store/kak1m3w6hlv6kwb5vahx541hphvn6l83-aws-crt-cpp-0.24.7/lib/libaws-crt-cpp.so(_ZN3Aws3Crt9ApiHandleC1EP13aws_allocator+0x2c) [0x7ffff7ca4e4c]
/build/source/build/src/aws-cpp-sdk-core/libaws-cpp-sdk-core.so(_ZN3Aws13InitializeCrtEv+0x2d) [0x7ffff7ec373d]
/build/source/build/src/aws-cpp-sdk-core/libaws-cpp-sdk-core.so(_ZN3Aws7InitAPIERKNS_10SDKOptionsE+0x105) [0x7ffff7ec16b5]
/build/source/build/tests/testing-resources/libtesting-resources.so(_ZN7testing9TestSuite3RunEv+0x91) [0x7ffff7f9fb11]
/build/source/build/tests/testing-resources/libtesting-resources.so(_ZN7testing8internal12UnitTestImpl11RunAllTestsEv+0x3e7) [0x7ffff7fa6f07]
/build/source/build/tests/testing-resources/libtesting-resources.so(_ZN7testing8UnitTest3RunEv+0x6b) [0x7ffff7f8bd4b]
/build/source/build/tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests() [0x42d556]
/nix/store/2614203agy7mdbh4bc5mj0q6mvjwkrwp-glibc-2.38-44/lib/libc.so.6(+0x280ce) [0x7ffff6e3f0ce]
/nix/store/2614203agy7mdbh4bc5mj0q6mvjwkrwp-glibc-2.38-44/lib/libc.so.6(__libc_start_main+0x89) [0x7ffff6e3f189]
/build/source/build/tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests() [0x44bb45]
Subprocess aborted
```
