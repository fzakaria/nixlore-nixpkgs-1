From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update solargraph gem and rubyPackages
Date: Thu, 03 Apr 2025 13:56:25 +0000
Message-ID: <395060.c2775880022@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060#issuecomment-2775880022
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this helps for debugging the failed builds:

- [iconv has been succeeding in hydra](https://hydra.nixos.org/job/nixpkgs/trunk/rubyPackages_3_3.iconv.x86_64-linux)
- I cannot find libv8 in hydra OR search.nixos.org unstable
- [ovirt-engine-sdk has been failing already since january](https://hydra.nixos.org/build/282743110), probably because of 83e1ebb0c67cb310adeeabf6c4ab6218dbad403d, see the [diff](https://hydra.nixos.org/api/scmdiff?type=git&branch=&rev2=6b11d6f03f4d4dd3b0607f8d09b111db159111b9&uri=https%3A%2F%2Fgithub.com%2Fnixos%2Fnixpkgs.git&rev1=0865a89b3260a76a70af170ef8e8394fc492ce78)
- [taglib-ruby was working as well](https://hydra.nixos.org/job/nixpkgs/trunk/rubyPackages_3_3.taglib-ruby.x86_64-linux)

Relevant logs:

Logs for `rubyPackages.iconv-x86_64-linux`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Unpacked gem: '/build/container/9czlnqlhxc9h2fynyg01kga2c2ikr3w8-iconv-1.1.0'
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/cnj8m4ma9097xsldmmqbdq496lwxqaf7-iconv-fix-incompatible-function-pointer-conversions.patch
patching file ext/iconv/iconv.c
Hunk #1 FAILED at 188.
Hunk #2 FAILED at 204.
Hunk #3 FAILED at 642.
Hunk #4 FAILED at 784.
Hunk #5 FAILED at 906.
5 out of 5 hunks FAILED -- saving rejects to file ext/iconv/iconv.c.rej
```
Logs for `rubyPackages.libv8-x86_64-linux`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/plugins
WARNING:  libv8-8.4.255.0.1 ships with a dangling symlink named vendor/depot_tools/chrome_set_ver pointing to missing vendor/depot_tools/cros file. Ignoring
WARNING:  libv8-8.4.255.0.1 ships with a dangling symlink named vendor/depot_tools/cbuildbot pointing to missing vendor/depot_tools/cros file. Ignoring
WARNING:  libv8-8.4.255.0.1 ships with a dangling symlink named vendor/depot_tools/cros_sdk pointing to missing vendor/depot_tools/cros file. Ignoring
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/76hsliqlypc9b38gz9pmmsvnys1xqms5-libv8-8.4.255.0.1.gem:
	ERROR: Failed to build gem native extension.

    current directory: /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/gems/libv8-8.4.255.0.1/ext/libv8
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/ruby extconf.rb
creating Makefile
sh: which: not found
sh: which: not found
sh: which: not found
/nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/gems/libv8-8.4.255.0.1/ext/libv8/builder.rb:57:in `setup_python!': libv8 requires python 2 to be installed in order to build, but it is currently not available (RuntimeError)
	from /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/gems/libv8-8.4.255.0.1/ext/libv8/builder.rb:39:in `build_libv8!'
	from /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/gems/libv8-8.4.255.0.1/ext/libv8/location.rb:24:in `install!'
	from extconf.rb:7:in `<main>'

extconf failed, exit code 1

Gem files will remain installed in /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/gems/libv8-8.4.255.0.1 for inspection.
Results logged to /nix/store/hia6ivqvr5znqpzgx7ka6lnni36mafy2-ruby3.3-libv8-8.4.255.0.1/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/libv8-8.4.255.0.1/gem_make.out

```
Logs for `rubyPackages.ovirt-engine-sdk-x86_64-linux`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Unpacked gem: '/build/container/kw1iwf7i813vi9b9n5y3vnjdl3jankzj-ovirt-engine-sdk-4.6.0'
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
WARNING:  expected RubyGems version 3.5.22, was 3.3.7
WARNING:  See https://guides.rubygems.org/specification-reference/ for help
  Successfully built RubyGem
  Name: ovirt-engine-sdk
  Version: 4.6.0
  File: ovirt-engine-sdk-4.6.0.gem
gem package built: ovirt-engine-sdk-4.6.0.gem
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing ovirt-engine-sdk-4.6.0.gem:
	ERROR: Failed to build gem native extension.

    current directory: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/gems/ovirt-engine-sdk-4.6.0/ext/ovirtsdk4c
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/ruby extconf.rb
checking for xml2-config... yes
checking for curl-config... yes
creating Makefile

current directory: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/gems/ovirt-engine-sdk-4.6.0/ext/ovirtsdk4c
make DESTDIR\= sitearchdir\=./.gem.20250403-56-49ofjz sitelibdir\=./.gem.20250403-56-49ofjz clean

current directory: /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/gems/ovirt-engine-sdk-4.6.0/ext/ovirtsdk4c
make DESTDIR\= sitearchdir\=./.gem.20250403-56-49ofjz sitelibdir\=./.gem.20250403-56-49ofjz
compiling ov_error.c
compiling ov_http_client.c
ov_http_client.c:216:29: warning: excess elements in array initializer
  216 |         .reserved = { NULL, NULL }
      |                             ^~~~
ov_http_client.c:216:29: note: (near initialization for 'ov_http_client_type.function.reserved')
ov_http_client.c: In function 'ov_http_client_debug_function':
ov_http_client.c:501:9: error: implicit declaration of function 'ruby_thread_has_gvl_p' [-Wimplicit-function-declaration]
  501 |     if (ruby_thread_has_gvl_p()) {
      |         ^~~~~~~~~~~~~~~~~~~~~
ov_http_client.c: In function 'ov_http_client_prepare_handle':
ov_http_client.c:983:8: warning: 'CURLOPT_PUT' is deprecated: since 7.12.1. Use CURLOPT_UPLOAD [-Wdeprecated-declarations]
  983 |        curl_easy_setopt(handle, CURLOPT_PUT, 1L);
      |        ^~~~~~~~~~~~~~~~
In file included from ov_http_client.c:21:
/nix/store/cn83nc0n8gkl0bi3spykczd3j44qkbq2-curl-8.12.1-dev/include/curl/curl.h:1300:3: note: declared here
 1300 |   CURLOPTDEPRECATED(CURLOPT_PUT, CURLOPTTYPE_LONG, 54,
      |   ^~~~~~~~~~~~~~~~~
ov_http_client.c:1009:47: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
 1009 |         rb_hash_foreach(request_ptr->headers, ov_http_client_add_header, (VALUE) headers);
      |                                               ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                               |
      |                                               int (*)(VALUE,  VALUE,  struct curl_slist **) {aka int (*)(long unsigned int,  long unsigned int,  struct curl_slist **)}
In file included from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/scan_args.h:37,
                 from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/ruby.h:46,
                 from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby.h:38,
                 from ov_http_client.c:17:
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long unsigned int,  long unsigned int)'} but argument is of type 'int (*)(VALUE,  VALUE,  struct curl_slist **)' {aka 'int (*)(long unsigned int,  long unsigned int,  struct curl_slist **)'}
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:248: ov_http_client.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/gems/ovirt-engine-sdk-4.6.0 for inspection.
Results logged to /nix/store/4f2lq61zikdd0c6rlfhsqsf75wqd6m6q-ruby3.3-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/ovirt-engine-sdk-4.6.0/gem_make.out

```
Logs for `rubyPackages.taglib-ruby-x86_64-linux`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/63kh7k947a1sb02cbvynf6w6bqcaz86c-taglib-ruby-2.0.0.gem:
	ERROR: Failed to build gem native extension.

    current directory: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/gems/taglib-ruby-2.0.0/ext/taglib_base
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/ruby extconf.rb
checking for -lstdc++... yes
checking for -ltag... yes
creating Makefile

current directory: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/gems/taglib-ruby-2.0.0/ext/taglib_base
make DESTDIR\= sitearchdir\=./.gem.20250403-32-dnad88 sitelibdir\=./.gem.20250403-32-dnad88 clean

current directory: /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/gems/taglib-ruby-2.0.0/ext/taglib_base
make DESTDIR\= sitearchdir\=./.gem.20250403-32-dnad88 sitelibdir\=./.gem.20250403-32-dnad88
compiling taglib_base_wrap.cxx
taglib_base_wrap.cxx: In function 'void SWIG_RubyInitializeTrackings()':
taglib_base_wrap.cxx:1274:29: warning: 'void ruby::backward::cxxanyargs::rb_define_virtual_variable(const char*, VALUE (*)(...), void (*)(...))' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 1274 |   rb_define_virtual_variable("SWIG_TRACKINGS_COUNT",
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
 1275 |                              VALUEFUNC(swig_ruby_trackings_count),
      |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1276 |                              SWIG_RUBY_VOID_ANYARGS_FUNC((rb_gvar_setter_t*)NULL));
      |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/anyargs.h:83,
                 from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/ruby.h:27,
                 from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby.h:38,
                 from taglib_base_wrap.cxx:875:
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:73:1: note: declared here
   73 | rb_define_virtual_variable(const char *q, type *w, void_type *e)
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~
taglib_base_wrap.cxx: In function 'void SWIG_RubyIterateTrackings(void (*)(void*, VALUE))':
taglib_base_wrap.cxx:1331:13: warning: 'int ruby::backward::cxxanyargs::rb_st_foreach(st_table*, int (*)(...), st_data_t)' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 1331 |   st_foreach(swig_ruby_trackings,
In file included from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:26,
                 from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:16:
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/st.h:146:20: note: declared here
  146 | #define st_foreach rb_st_foreach
      |                    ^~~~~~~~~~~~~
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:432:1: note: in expansion of macro 'st_foreach'
  432 | st_foreach(st_table *q, int_type *w, st_data_t e)
      | ^~~~~~~~~~
taglib_base_wrap.cxx: At global scope:
taglib_base_wrap.cxx:2073:43: error: 'offset_t' is not a member of 'TagLib'
 2073 | VALUE taglib_offset_t_to_ruby_int(TagLib::offset_t off) {
      |                                           ^~~~~~~~
taglib_base_wrap.cxx: In function 'int SWIG_AsVal_unsigned_SS_long(VALUE, long unsigned int*)':
taglib_base_wrap.cxx:2194:18: warning: 'VALUE ruby::backward::cxxanyargs::rb_rescue(VALUE (*)(...), VALUE, VALUE (*)(...), VALUE)' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 2194 |     if (rb_rescue(VALUEFUNC(SWIG_AUX_NUM2ULONG), (VALUE)a, VALUEFUNC(SWIG_ruby_failed), 0) != Qnil) {
      |         ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:260:1: note: declared here
  260 | rb_rescue(type *q, VALUE w, type *e, VALUE r)
      | ^~~~~~~~~
taglib_base_wrap.cxx: In function 'int SWIG_AsVal_long(VALUE, long int*)':
taglib_base_wrap.cxx:2247:18: warning: 'VALUE ruby::backward::cxxanyargs::rb_rescue(VALUE (*)(...), VALUE, VALUE (*)(...), VALUE)' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 2247 |     if (rb_rescue(VALUEFUNC(SWIG_AUX_NUM2LONG), (VALUE)a, VALUEFUNC(SWIG_ruby_failed), 0) != Qnil) {
      |         ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:260:1: note: declared here
  260 | rb_rescue(type *q, VALUE w, type *e, VALUE r)
      | ^~~~~~~~~
taglib_base_wrap.cxx: In function 'int SWIG_AsVal_unsigned_SS_long_SS_long(VALUE, long long unsigned int*)':
taglib_base_wrap.cxx:2319:18: warning: 'VALUE ruby::backward::cxxanyargs::rb_rescue(VALUE (*)(...), VALUE, VALUE (*)(...), VALUE)' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 2319 |     if (rb_rescue(VALUEFUNC(SWIG_AUX_NUM2ULL), (VALUE)a, VALUEFUNC(SWIG_ruby_failed), 0) != Qnil) {
      |         ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:260:1: note: declared here
  260 | rb_rescue(type *q, VALUE w, type *e, VALUE r)
      | ^~~~~~~~~
taglib_base_wrap.cxx: In function 'int SWIG_AsVal_long_SS_long(VALUE, long long int*)':
taglib_base_wrap.cxx:2372:18: warning: 'VALUE ruby::backward::cxxanyargs::rb_rescue(VALUE (*)(...), VALUE, VALUE (*)(...), VALUE)' is deprecated: Use of ANYARGS in this function is deprecated [-Wdeprecated-declarations]
 2372 |     if (rb_rescue(VALUEFUNC(SWIG_AUX_NUM2LL), (VALUE)a, VALUEFUNC(SWIG_ruby_failed), 0) != Qnil) {
      |         ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/include/ruby-3.3.0/ruby/backward/cxxanyargs.hpp:260:1: note: declared here
  260 | rb_rescue(type *q, VALUE w, type *e, VALUE r)
      | ^~~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_Tag_join_tag_values(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:2984:25: error: 'joinTagValues' is not a member of 'TagLib::Tag'
 2984 |   result = TagLib::Tag::joinTagValues((TagLib::StringList const &)*arg1);
      |                         ^~~~~~~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_find__SWIG_0(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3305:11: error: 'offset_t' is not a member of 'TagLib'
 3305 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3313:11: error: 'offset_t' is not a member of 'TagLib'
 3313 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3332:3: error: 'arg3' was not declared in this scope; did you mean 'arg4'?
 3332 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg4
taglib_base_wrap.cxx:3332:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3332 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx:3337:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3337 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2,arg3,(TagLib::ByteVector const &)*arg4);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3337:21: error: 'offset_t' is not a member of 'TagLib'
 3337 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2,arg3,(TagLib::ByteVector const &)*arg4);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3339:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3339 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_find__SWIG_1(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3351:11: error: 'offset_t' is not a member of 'TagLib'
 3351 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3357:11: error: 'offset_t' is not a member of 'TagLib'
 3357 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3376:3: error: 'arg3' was not declared in this scope; did you mean 'arg2'?
 3376 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg2
taglib_base_wrap.cxx:3376:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3376 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx:3377:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3377 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2,arg3);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3377:21: error: 'offset_t' is not a member of 'TagLib'
 3377 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2,arg3);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3379:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3379 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_find__SWIG_2(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3394:11: error: 'offset_t' is not a member of 'TagLib'
 3394 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3409:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3409 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3409:21: error: 'offset_t' is not a member of 'TagLib'
 3409 |   result = (TagLib::offset_t)(arg1)->find((TagLib::ByteVector const &)*arg2);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3411:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3411 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_rfind__SWIG_0(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3500:11: error: 'offset_t' is not a member of 'TagLib'
 3500 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3508:11: error: 'offset_t' is not a member of 'TagLib'
 3508 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3527:3: error: 'arg3' was not declared in this scope; did you mean 'arg4'?
 3527 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg4
taglib_base_wrap.cxx:3527:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3527 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx:3532:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3532 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2,arg3,(TagLib::ByteVector const &)*arg4);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3532:21: error: 'offset_t' is not a member of 'TagLib'
 3532 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2,arg3,(TagLib::ByteVector const &)*arg4);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3534:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3534 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_rfind__SWIG_1(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3546:11: error: 'offset_t' is not a member of 'TagLib'
 3546 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3552:11: error: 'offset_t' is not a member of 'TagLib'
 3552 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3571:3: error: 'arg3' was not declared in this scope; did you mean 'arg2'?
 3571 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg2
taglib_base_wrap.cxx:3571:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3571 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx:3572:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3572 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2,arg3);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3572:21: error: 'offset_t' is not a member of 'TagLib'
 3572 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2,arg3);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3574:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3574 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_rfind__SWIG_2(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3589:11: error: 'offset_t' is not a member of 'TagLib'
 3589 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3604:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 3604 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2);
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:3604:21: error: 'offset_t' is not a member of 'TagLib'
 3604 |   result = (TagLib::offset_t)(arg1)->rfind((TagLib::ByteVector const &)*arg2);
      |                     ^~~~~~~~
taglib_base_wrap.cxx:3606:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 3606 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_insert__SWIG_0(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3705:11: error: 'offset_t' is not a member of 'TagLib'
 3705 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3731:3: error: 'arg3' was not declared in this scope; did you mean 'arg4'?
 3731 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg4
taglib_base_wrap.cxx:3731:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3731 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_insert__SWIG_1(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3748:11: error: 'offset_t' is not a member of 'TagLib'
 3748 |   TagLib::offset_t arg3 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3771:3: error: 'arg3' was not declared in this scope; did you mean 'arg2'?
 3771 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |   ^~~~
      |   arg2
taglib_base_wrap.cxx:3771:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3771 |   arg3 = static_cast< TagLib::offset_t >(val3);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_remove_block__SWIG_0(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3888:11: error: 'offset_t' is not a member of 'TagLib'
 3888 |   TagLib::offset_t arg2 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3909:3: error: 'arg2' was not declared in this scope; did you mean 'arg3'?
 3909 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |   ^~~~
      |   arg3
taglib_base_wrap.cxx:3909:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3909 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_remove_block__SWIG_1(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:3925:11: error: 'offset_t' is not a member of 'TagLib'
 3925 |   TagLib::offset_t arg2 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:3943:3: error: 'arg2' was not declared in this scope; did you mean 'arg1'?
 3943 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |   ^~~~
      |   arg1
taglib_base_wrap.cxx:3943:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 3943 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_seek__SWIG_0(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:4114:11: error: 'offset_t' is not a member of 'TagLib'
 4114 |   TagLib::offset_t arg2 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:4135:3: error: 'arg2' was not declared in this scope; did you mean 'arg3'?
 4135 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |   ^~~~
      |   arg3
taglib_base_wrap.cxx:4135:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 4135 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_seek__SWIG_1(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:4151:11: error: 'offset_t' is not a member of 'TagLib'
 4151 |   TagLib::offset_t arg2 ;
      |           ^~~~~~~~
taglib_base_wrap.cxx:4169:3: error: 'arg2' was not declared in this scope; did you mean 'arg1'?
 4169 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |   ^~~~
      |   arg1
taglib_base_wrap.cxx:4169:31: error: 'offset_t' in namespace 'TagLib' does not name a type
 4169 |   arg2 = static_cast< TagLib::offset_t >(val2);
      |                               ^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_tell(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:4260:11: error: 'offset_t' is not a member of 'TagLib'
 4260 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:4271:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 4271 |   result = (TagLib::offset_t)((TagLib::File const *)arg1)->tell();
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:4271:21: error: 'offset_t' is not a member of 'TagLib'
 4271 |   result = (TagLib::offset_t)((TagLib::File const *)arg1)->tell();
      |                     ^~~~~~~~
taglib_base_wrap.cxx:4273:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 4273 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_File_length(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:4286:11: error: 'offset_t' is not a member of 'TagLib'
 4286 |   TagLib::offset_t result;
      |           ^~~~~~~~
taglib_base_wrap.cxx:4297:3: error: 'result' was not declared in this scope; did you mean 'vresult'?
 4297 |   result = (TagLib::offset_t)(arg1)->length();
      |   ^~~~~~
      |   vresult
taglib_base_wrap.cxx:4297:21: error: 'offset_t' is not a member of 'TagLib'
 4297 |   result = (TagLib::offset_t)(arg1)->length();
      |                     ^~~~~~~~
taglib_base_wrap.cxx:4299:42: error: 'taglib_offset_t_to_ruby_int' cannot be used as a function
 4299 |     vresult = taglib_offset_t_to_ruby_int(result);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
taglib_base_wrap.cxx: In function 'VALUE _wrap_FileRef_clear_file_type_resolvers(int, VALUE*, VALUE)':
taglib_base_wrap.cxx:4703:20: error: 'clearFileTypeResolvers' is not a member of 'TagLib::FileRef'
 4703 |   TagLib::FileRef::clearFileTypeResolvers();
      |                    ^~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:232: taglib_base_wrap.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/gems/taglib-ruby-2.0.0 for inspection.
Results logged to /nix/store/k9m9ilzhl6jsw2qd0an5ykqjdyhcbf1c-ruby3.3-taglib-ruby-2.0.0/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/taglib-ruby-2.0.0/gem_make.out
```
