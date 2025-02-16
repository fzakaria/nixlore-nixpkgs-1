From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 19:08:34 +0000
Message-ID: <378737.c2661574133@nixpkgs.nixlore.dev>
In-Reply-To: <378737@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#issuecomment-2661574133
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the Java‐based tests, `pkcs11-tool` and `pkcs-crypt` are failing, but I can’t wrap my head around it.

I tried both swtpm and ibm-sw-tpm2 as emulators, but the tests fail with both of them.

**pkcs-crypt:**

```
WARNING:esys:src/tss2-esys/api/Esys_Unseal.c:295:Esys_Unseal_Finish() Received TPM Error 
ERROR:esys:src/tss2-esys/api/Esys_Unseal.c:98:Esys_Unseal() Esys Finish ErrorCode (0x0000098e) 
ERROR: Esys_Unseal: tpm:session(1):the authorization HMAC check failed and DA counter incremented
ERROR: Error unsealing wrapping key
[       OK ] test_aes_always_authenticate
[ RUN      ] test_aes_encrypt_decrypt_oneshot_5_2_returns
[       OK ] test_aes_encrypt_decrypt_oneshot_5_2_returns
[ RUN      ] test_aes_encrypt_decrypt_5_2_returns
[       OK ] test_aes_encrypt_decrypt_5_2_returns
[ RUN      ] test_aes_encrypt_decrypt_good
[       OK ] test_aes_encrypt_decrypt_good
[ RUN      ] test_aes_encrypt_decrypt_oneshot_good
[       OK ] test_aes_encrypt_decrypt_oneshot_good
[ RUN      ] test_rsa_oaep_encrypt_decrypt_oneshot_good
[       OK ] test_rsa_oaep_encrypt_decrypt_oneshot_good
[ RUN      ] test_cert_no_good
ERROR: Cannot use tobj id 17 in a crypto operation
ERROR: Cannot use tobj id 17 in a crypto operation
[       OK ] test_cert_no_good
[ RUN      ] test_rsa_x509_encrypt_decrypt_oneshot_good
[       OK ] test_rsa_x509_encrypt_decrypt_oneshot_good
[ RUN      ] test_rsa_pkcs_encrypt_decrypt_public_5_2_returns_good
[       OK ] test_rsa_pkcs_encrypt_decrypt_public_5_2_returns_good
[ RUN      ] test_aes_big_blockboundary_buffer_encrypt_decrypt_oneshot_5_2_returns
[       OK ] test_aes_big_blockboundary_buffer_encrypt_decrypt_oneshot_5_2_returns
[ RUN      ] test_aes_big_blockboundary_buffer_encrypt_decrypt_oneshot_5_2_returns
[       OK ] test_aes_big_blockboundary_buffer_encrypt_decrypt_oneshot_5_2_returns
[ RUN      ] test_aes_cbc_non_block_boundary_plaintext
[  ERROR   ] --- difference at offset 32 0x21 0xffffff87
difference at offset 33 0x22 0x17
difference at offset 34 0x23 0xffffff86
difference at offset 35 0x24 0x25
difference at offset 36 0x25 0x17
difference at offset 37 0x26 0xfffffff8
difference at offset 38 0x27 0x3c
difference at offset 39 0x28 0xffffff9d
difference at offset 40 0x29 0x3c
difference at offset 41 0x2a 0xffffffc0
difference at offset 42 0x2b 0xffffffe3
difference at offset 43 0x2c 0x0d
difference at offset 44 0x2d 0x32
difference at offset 45 0x2e 0x39
difference at offset 46 0x2f 0xffffffbc
difference at offset 47 0x30 0xffffffdb
...
16 bytes of 0x7fffffff9a60 and 0x7fffffff9af0 differ
[   LINE   ] --- test/integration/pkcs-crypt.int.c:1013: error: Failure!
[  FAILED  ] test_aes_cbc_non_block_boundary_plaintext
[ RUN      ] test_aes_0_bytes
[       OK ] test_aes_0_bytes
[ RUN      ] test_aes_cbc_non_block_boundary_plaintext_bad
[       OK ] test_aes_cbc_non_block_boundary_plaintext_bad
[ RUN      ] test_aes_cbc_pad_small_oneshot
[       OK ] test_aes_cbc_pad_small_oneshot
[ RUN      ] test_aes_cbc_pad_issue730
[       OK ] test_aes_cbc_pad_issue730
[ RUN      ] test_aes_cbc_pad_multiple_blocks
[  ERROR   ] --- difference at offset 32 0x21 0xffffff87
difference at offset 33 0x22 0x17
difference at offset 34 0x23 0xffffff86
difference at offset 35 0x24 0x25
difference at offset 36 0x25 0x17
difference at offset 37 0x26 0xfffffff8
difference at offset 38 0x27 0x3c
difference at offset 39 0x28 0xffffff9d
difference at offset 40 0x29 0x3c
difference at offset 41 0x2a 0xffffffc0
difference at offset 42 0x2b 0xffffffe3
difference at offset 43 0x2c 0x0d
difference at offset 44 0x2d 0x32
difference at offset 45 0x2e 0x39
difference at offset 46 0x2f 0xffffffbc
difference at offset 47 0x30 0xffffffdb
...
16 bytes of 0x7fffffff9a80 and 0x7fffffff9ab0 differ
[   LINE   ] --- test/integration/pkcs-crypt.int.c:1394: error: Failure!
[  FAILED  ] test_aes_cbc_pad_multiple_blocks
[ RUN      ] test_aes_cbc_pad_multiple_blocks_with_extra
[       OK ] test_aes_cbc_pad_multiple_blocks_with_extra
[ RUN      ] test_aes_ctr_multiple_blocks
[  ERROR   ] --- difference at offset 32 0x21 0x0b
difference at offset 33 0x22 0xffffff91
difference at offset 34 0x23 0x36
difference at offset 35 0x24 0x27
difference at offset 36 0x25 0x08
difference at offset 37 0x26 0x52
difference at offset 38 0x27 0xffffffa4
difference at offset 39 0x28 0x48
difference at offset 40 0x29 0x3c
difference at offset 41 0x2a 0x68
difference at offset 42 0x2b 0xffffffe7
difference at offset 43 0x2c 0xffffffae
difference at offset 44 0x2d 0x66
difference at offset 45 0x2e 0x45
difference at offset 46 0x2f 0xffffff89
difference at offset 47 0x30 0x2d
...
16 bytes of 0x7fffffff9a60 and 0x7fffffff9af0 differ
[   LINE   ] --- test/integration/pkcs-crypt.int.c:1703: error: Failure!
[  FAILED  ] test_aes_ctr_multiple_blocks
[ RUN      ] test_aes_ctr_one_block_oneshot
[       OK ] test_aes_ctr_one_block_oneshot
[ RUN      ] test_aes_ctr_bad_counter_size
ERROR: TPM Requires ulCounterBits to be 16, got 12
ERROR: TPM Requires ulCounterBits to be 16, got 12
[       OK ] test_aes_ctr_bad_counter_size
[==========] tests: 21 test(s) run.
[  PASSED  ] 18 test(s).
[  FAILED  ] tests: 3 test(s), listed below:
[  FAILED  ] test_aes_cbc_non_block_boundary_plaintext
[  FAILED  ] test_aes_cbc_pad_multiple_blocks
[  FAILED  ] test_aes_ctr_multiple_blocks
```

**pkcs11-tool:**

```
export TPM2_PKCS11_STORE=/tmp/tpm_simulator_YVqhWK
./test/integration/pkcs11-tool.sh
modpath=/build/source/src/.libs/libtpm2_pkcs11.so
Finding cert
Using slot 0 with a present token (0x1)
/P_RSA/HE/EK:/P_RSA/HE:/P_RSA/HS/SRK:/P_RSA/HS:/P_RSA/LOCKOUT:/P_RSA/HNExecution of ./test/integration/pkcs11-tool.sh failed: 1
FAIL test/integration/pkcs11-tool.sh (exit status: 1)
```
