From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multipass: 1.12.1 -> 1.12.2
Date: Wed, 08 Nov 2023 12:03:59 +0000
Message-ID: <266214.c1801753479@nixpkgs.nixlore.dev>
In-Reply-To: <266214@nixpkgs.nixlore.dev>
References: <266214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266214#issuecomment-1801753479
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some build error occurred. It seems to be happening on `nixos-unstable` too.
```
/build/source/3rd-party/yaml-cpp/include/yaml-cpp/node/detail/node_iterator.h:56:19: warning: 'template<class _Category, class _Tp, class _Distance, class _Pointer, class _Reference> struct std::iterator' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   56 |     : public std::iterator<std::forward_iterator_tag, node_iterator_value<V>,
      |                   ^~~~~~~~
In file included from /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/string:45,
                 from /build/source/include/multipass/cert_store.h:23,
                 from /build/source/include/multipass/client_cert_store.h:21,
                 from /build/source/src/cert/client_cert_store.cpp:18:
/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/stl_iterator_base_types.h:127:34: note: declared here
  127 |     struct _GLIBCXX17_DEPRECATED iterator
      |                                  ^~~~~~~~
/build/source/src/cert/ssl_cert_provider.cpp:55:44: error: ignoring attributes on template argument 'int (*)(FILE*)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wignored-attributes-Werror=ignored-attributes8;;]
   55 |     std::unique_ptr<FILE, decltype(fclose)*> fp;
      |                                            ^
/build/source/src/cert/ssl_cert_provider.cpp: In constructor '{anonymous}::EVPKey::EVPKey()':
/build/source/src/cert/ssl_cert_provider.cpp:66:53: warning: 'void EC_KEY_free(EC_KEY*)' is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   66 |         std::unique_ptr<EC_KEY, decltype(EC_KEY_free)*> ec_key(EC_KEY_new_by_curve_name(NID_X9_62_prime256v1),
      |                                                     ^
In file included from /nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/x509.h:33,
                 from /nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/pem.h:23,
                 from /build/source/src/cert/ssl_cert_provider.cpp:24:
/nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/ec.h:1003:28: note: declared here
 1003 | OSSL_DEPRECATEDIN_3_0 void EC_KEY_free(EC_KEY *key);
      |                            ^~~~~~~~~~~
/build/source/src/cert/ssl_cert_provider.cpp:66:88: warning: 'EC_KEY* EC_KEY_new_by_curve_name(int)' is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   66 |         std::unique_ptr<EC_KEY, decltype(EC_KEY_free)*> ec_key(EC_KEY_new_by_curve_name(NID_X9_62_prime256v1),
      |                                                                ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
/nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/ec.h:998:31: note: declared here
  998 | OSSL_DEPRECATEDIN_3_0 EC_KEY *EC_KEY_new_by_curve_name(int nid);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/cert/ssl_cert_provider.cpp:67:75: warning: 'void EC_KEY_free(EC_KEY*)' is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   67 |                                                                EC_KEY_free);
      |                                                                           ^
/nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/ec.h:1003:28: note: declared here
 1003 | OSSL_DEPRECATEDIN_3_0 void EC_KEY_free(EC_KEY *key);
      |                            ^~~~~~~~~~~
/build/source/src/cert/ssl_cert_provider.cpp:71:33: warning: 'int EC_KEY_generate_key(EC_KEY*)' is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   71 |         if (!EC_KEY_generate_key(ec_key.get()))
      |              ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
/nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include/openssl/ec.h:1101:27: note: declared here
 1101 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_generate_key(EC_KEY *key);
      |                           ^~~~~~~~~~~~~~~~~~~
cc1plus: note: unrecognized command-line option '-Wno-gnu' may have been intended to silence earlier diagnostics
cc1plus: note: unrecognized command-line option '-Wno-nested-anon-types' may have been intended to silence earlier diagnostics
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-gnu' may have been intended to silence earlier diagnostics
cc1plus: note: unrecognized command-line option '-Wno-nested-anon-types' may have been intended to silence earlier diagnostics
cc1plus: all warnings being treated as errors
make[2]: *** [src/cert/CMakeFiles/cert.dir/build.make:104: src/cert/CMakeFiles/cert.dir/ssl_cert_provider.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:6594: src/cert/CMakeFiles/cert.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/93v7064rjnrlpgf1dnczm4sdfg0sr0q3-multipass-1.12.2.drv' failed with exit code 2;
       last 10 log lines:
       > cc1plus: note: unrecognized command-line option '-Wno-gnu' may have been intended to silence earlier diagnostics
       > cc1plus: note: unrecognized command-line option '-Wno-nested-anon-types' may have been intended to silence earlier diagnostics
       > At global scope:
       > cc1plus: note: unrecognized command-line option '-Wno-gnu' may have been intended to silence earlier diagnostics
       > cc1plus: note: unrecognized command-line option '-Wno-nested-anon-types' may have been intended to silence earlier diagnostics
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/cert/CMakeFiles/cert.dir/build.make:104: src/cert/CMakeFiles/cert.dir/ssl_cert_provider.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:6594: src/cert/CMakeFiles/cert.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/93v7064rjnrlpgf1dnczm4sdfg0sr0q3-multipass-1.12.2.drv'.
error: 1 dependencies of derivation '/nix/store/hymd7h9nfdx8ffgdl0md9nddbnwg5p44-system-path.drv' failed to build
```
Any ideas?
