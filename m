From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiec61850: Add mbedtls support
Date: Tue, 15 Jul 2025 21:15:39 +0000
Message-ID: <403075.c3075695755@nixpkgs.nixlore.dev>
In-Reply-To: <403075@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075#issuecomment-3075695755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403075`
Commit: `f24df1304f1f550e1d8fdf8fc5af64af0f625eac`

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
<pre>  "_mbedtls_x509_crt_parse", referenced from:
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
[ 77%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/server_example_simple.c.o
[ 77%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/static_model.c.o
[ 78%] Linking C executable server_example_simple
[ 78%] Built target server_example_simple
make: *** [Makefile:166: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

libiec61850
<pre>  "_mbedtls_x509_crt_parse", referenced from:
      _TLSConfiguration_setOwnCertificate in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addAllowedCertificate in libhal-shared.a(tls_mbedtls.c.o)
      _TLSConfiguration_addCACertificate in libhal-shared.a(tls_mbedtls.c.o)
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
[ 77%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/server_example_simple.c.o
[ 77%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/static_model.c.o
[ 78%] Linking C executable server_example_simple
[ 78%] Built target server_example_simple
make: *** [Makefile:166: all] Error 2</pre>
