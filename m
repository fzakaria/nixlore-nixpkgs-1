From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Fri, 05 Dec 2025 09:34:13 +0000
Message-ID: <414478.c3616019217@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#issuecomment-3616019217
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414478`
Commit: `f5ea30e608801d877d48877c65e31518a418f2f8`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- ioq3-scion
- libpulsar
- pc-ble-driver
- python312Packages.pulsar-client
- python312Packages.pulsar-client.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist

  :white_check_mark: 19 packages built:

- asio (asio_1_36_0)
- asio_1_32_0
- crow
- freedv
- maa-assistant-arknights
- maa-cli
- musikcube
- musikcube.dev
- nfd
- nixpkgs-manual
- nuraft
- opendht
- opendht.dev
- opendht.lib
- opendht.man
- pan-bindings
- restinio
- snapcast
- websocketpp

---

Error logs: `aarch64-darwin`

ioq3-scion
<pre>      _Netchan_InitSession in net_chan.o
  &quot;_sodium_base642bin&quot;, referenced from:
      _Netchan_InitSession in net_chan.o
  &quot;_sodium_bin2base64&quot;, referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  &quot;_sodium_increment&quot;, referenced from:
      _Netchan_SendEncrypted in net_chan.o
  &quot;_sodium_init&quot;, referenced from:
      _main in sys_main.o
  &quot;_sodium_memzero&quot;, referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-arm64/ioquake3.arm64] Error 1
rm build/release-darwin-arm64/renderergl2/glsl/bokeh_fp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-arm64/renderergl2/glsl/bokeh_vp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_vp.c
make[2] : on quitte le répertoire « /nix/var/nix/builds/nix-69635-2656355118/source »
make[1]: *** [Makefile:1639: targets] Error 2
make[1] : on quitte le répertoire « /nix/var/nix/builds/nix-69635-2656355118/source »
make: *** [Makefile:1550: release] Error 2</pre>

libpulsar
<pre>[  6%] Building CXX object lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/Authentication.cc.o
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:142: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/Backoff.cc.o] Error 1
make[2]: *** Attente des tâches non terminées....
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:156: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/BatchMessageContainer.cc.o] Error 1
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:114: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/AckGroupingTrackerEnabled.cc.o] Error 1
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:170: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/BatchMessageContainerBase.cc.o] Error 1
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:86: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/AckGroupingTracker.cc.o] Error 1
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:184: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/BatchMessageKeyBasedContainer.cc.o] Error 1
clang++: error: unsupported option &#x27;-mpclmul&#x27; for target &#x27;arm64-apple-darwin&#x27;
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:100: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/AckGroupingTrackerDisabled.cc.o] Error 1
make[2]: *** [lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/build.make:128: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/Authentication.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:237: lib/CMakeFiles/PULSAR_OBJECT_LIB.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

pc-ble-driver
<pre>   85 |         log(source_loc{}, lvl, fmt, std::forward&lt;Args&gt;(args)...);
      |         ^
/nix/store/c1gfbs4qi9djgfz5v103z29ysdmmlh1c-spdlog-1.15.3-dev/include/spdlog/logger.h:150:9: note: in instantiation of function template specialization &#x27;spdlog::logger::log&lt;testutil::Role, std::string, std::string&gt;&#x27; requested here
  150 |         log(level::err, fmt, std::forward&lt;Args&gt;(args)...);
      |         ^
/nix/var/nix/builds/nix-69635-2656355120/source/test/softdevice_api/testcase_issue_128bit_uuid.cpp:368:43: note: in instantiation of function template specialization &#x27;spdlog::logger::error&lt;testutil::Role, std::string, std::string&gt;&#x27; requested here
  368 |                             get_logger()-&gt;error(
      |                                           ^
/nix/var/nix/builds/nix-69635-2656355120/source/test/util/include/test_util_role.h:21:10: note: candidate function template not viable: &#x27;this&#x27; argument has type &#x27;const formatter&lt;testutil::Role, char_type&gt;&#x27; (aka &#x27;const formatter&lt;testutil::Role, char&gt;&#x27;), but method is not marked const
   21 |     auto format(const testutil::Role &amp;role, FormatContext &amp;ctx) -&gt; decltype(ctx.out())
      |          ^
12 warnings and 1 error generated.
make[2]: *** [test/CMakeFiles/test_sd_api_v5.dir/build.make:121: test/CMakeFiles/test_sd_api_v5.dir/softdevice_api/testcase_issue_128bit_uuid.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:743: test/CMakeFiles/test_sd_api_v6.dir/all] Error 2
make[1]: *** Attente des tâches non terminées....
make[1]: *** [CMakeFiles/Makefile2:679: test/CMakeFiles/test_sd_api_v3.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:615: test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:647: test/CMakeFiles/test_sd_api_v2.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:711: test/CMakeFiles/test_sd_api_v5.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
