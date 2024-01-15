From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.onnx
Date: Mon, 15 Jan 2024 04:37:46 +0000
Message-ID: <281065.c1891289911@nixpkgs.nixlore.dev>
In-Reply-To: <281065@nixpkgs.nixlore.dev>
References: <281065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281065#issuecomment-1891289911
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the log file is incomplete, how do I get a full log file outside of the pager? This snippet might be enough, but would be best if I could give a full log
```
[  7%] Built target gen_onnx_data_proto
[  8%] Building CXX object CMakeFiles/onnx_proto.dir/onnx/onnx-ml.pb.cc.o
[  9%] Building CXX object CMakeFiles/onnx_proto.dir/onnx/onnx-operators-ml.pb.cc.o
[ 10%] Building CXX object CMakeFiles/onnx_proto.dir/onnx/onnx-data.pb.cc.o
In file included from /nix/store/kdff9wgmdncv2bhik6mppra5nni10aa8-protobuf-24.4/include/google/protobuf/stubs/common.h:44,
                 from /nix/store/kdff9wgmdncv2bhik6mppra5nni10aa8-protobuf-24.4/include/google/protobuf/io/coded_stream.h:130,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-ml.pb.h:24,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-ml.pb.cc:4:
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:52:26: error: ‘string_view’ in namespace ‘std’ does not name a type
   52 | using string_view = std::string_view;
      |                          ^~~~~~~~~~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:52:21: note: ‘std::string_view’ is only available from C++17 onwards
   52 | using string_view = std::string_view;
      |                     ^~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:686:8: error: ‘string_view’ does not name a type
  686 | inline string_view ClippedSubstr(string_view s, size_t pos,
      |        ^~~~~~~~~~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:697:11: error: ‘string_view’ does not name a type
  697 | constexpr string_view NullSafeStringView(const char* p) {
      |           ^~~~~~~~~~~
In file included from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/check_op.h:36,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/check_impl.h:19,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/absl_check.h:38,
                 from /nix/store/kdff9wgmdncv2bhik6mppra5nni10aa8-protobuf-24.4/include/google/protobuf/io/coded_stream.h:132:
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/nullstream.h:49:32: error: ‘absl::string_view’ has not been declared
   49 |   NullStream& AtLocation(absl::string_view, int) { return *this; }
      |                                ^~~~~~~~~~~
In file included from /nix/store/kdff9wgmdncv2bhik6mppra5nni10aa8-protobuf-24.4/include/google/protobuf/stubs/common.h:44,
                 from /nix/store/kdff9wgmdncv2bhik6mppra5nni10aa8-protobuf-24.4/include/google/protobuf/io/coded_stream.h:130,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-operators-ml.pb.h:24,
                 from /build/source/.setuptools-cmake-build/onnx/onnx-operators-ml.pb.cc:4:
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:52:26: error: ‘string_view’ in namespace ‘std’ does not name a type
   52 | using string_view = std::string_view;
      |                          ^~~~~~~~~~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:52:21: note: ‘std::string_view’ is only available from C++17 onwards
   52 | using string_view = std::string_view;
      |                     ^~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:686:8: error: ‘string_view’ does not name a type
  686 | inline string_view ClippedSubstr(string_view s, size_t pos,
      |        ^~~~~~~~~~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/strings/string_view.h:697:11: error: ‘string_view’ does not name a type
  697 | constexpr string_view NullSafeStringView(const char* p) {
      |           ^~~~~~~~~~~
In file included from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/time/time.h:89,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/log_entry.h:35,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/log_message.h:41,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/strip.h:24,
                 from /nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/log/internal/check_op.h:37:
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/time/civil_time.h:489:27: error: ‘string_view’ is not a member of ‘absl’
  489 | bool ParseCivilTime(absl::string_view s, CivilSecond* c);
      |                           ^~~~~~~~~~~
/nix/store/xpxz880b33kilbw5lccvrqjk40i05ykp-abseil-cpp-20230125.3/include/absl/time/civil_time.h:489:53: error: expected primary-expression before ‘*’ token
```
