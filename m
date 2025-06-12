From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiec61850: Add mbedtls support
Date: Thu, 12 Jun 2025 14:05:46 +0000
Message-ID: <403075.c2966937710@nixpkgs.nixlore.dev>
In-Reply-To: <403075@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075#issuecomment-2966937710
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403075`
Commit: `c598f93339b9ca494ec657f7e118f3506d6edae5`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libiec61850
- libiec61850.debug

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libiec61850
- libiec61850.debug

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- libiec61850

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libiec61850

---

Error logs: `x86_64-darwin`

libiec61850
<pre>      _verifyCertificate in libhal-shared.a(tls_mbedtls.c.o)
  "_mbedtls_x509_crt_init", referenced from:
      _TLSConfiguration_create in libhal-shared.a(tls_mbedtls.c.o)
  "_mbedtls_x509_crt_parse", referenced from:
      _TLSConfiguration_setOwnCertificate in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addAllowedCertificate in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addCACertificate in libhal-shared.a(tls_mbedtls.c.o)
  "_mbedtls_x509_crt_parse_file", referenced from:
      _TLSConfiguration_setOwnCertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addAllowedCertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addCACertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
  "_psa_crypto_init", referenced from:
      _TLSConfiguration_create in libhal-shared.a(tls_mbedtls.c.o)
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/CMakeFiles/iec61850-shared.dir/build.make:2885: src/libiec61850.1.6.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2817: src/CMakeFiles/iec61850-shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 77%] Built target iec61850
make: *** [Makefile:166: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

libiec61850
<pre>      _TLSConfiguration_addCACertificate in libhal-shared.a(tls_mbedtls.c.o)
  "_mbedtls_x509_crt_parse_file", referenced from:
      _TLSConfiguration_setOwnCertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addAllowedCertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addCACertificateFromFile in libhal-shared.a(tls_mbedtls.c.o)
  "_psa_crypto_init", referenced from:
      _TLSConfiguration_create in libhal-shared.a(tls_mbedtls.c.o)
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/CMakeFiles/iec61850-shared.dir/build.make:2885: src/libiec61850.1.6.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2817: src/CMakeFiles/iec61850-shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 86%] Building C object examples/server_example_files/CMakeFiles/server_example_files.dir/static_model.c.o
[ 86%] Built target server_example_threadless
[ 86%] Linking C executable server_example_sg
[ 86%] Built target server_example_61400_25
[ 87%] Linking C executable server_example_files
[ 87%] Built target server_example_sg
[ 87%] Built target server_example_files
make: *** [Makefile:166: all] Error 2</pre>
