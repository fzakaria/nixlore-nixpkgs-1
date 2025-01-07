From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 07:37:36 +0000
Message-ID: <370258.c2574576048@nixpkgs.nixlore.dev>
In-Reply-To: <370258@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#issuecomment-2574576048
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older versions of protobuf set [very restrictive COPTS](https://github.com/protocolbuffers/protobuf/blob/2434ef2adf0c74149b9d547ac5fb545a1ff8b6b5/build_defs/cpp_opts.bzl#L20-L26) (including -Werror) on individual cc_library targets [here](https://github.com/protocolbuffers/protobuf/blob/2434ef2adf0c74149b9d547ac5fb545a1ff8b6b5/src/google/protobuf/BUILD.bazel#L8) and [here](https://github.com/protocolbuffers/protobuf/blob/2434ef2adf0c74149b9d547ac5fb545a1ff8b6b5/src/google/protobuf/BUILD.bazel#L574).

How to test
```
$ bazel cquery --output=build @com_google_protobuf//src/google/protobuf
INFO: Analyzed target //src/google/protobuf:protobuf (0 packages loaded, 0 targets configured).
INFO: Found 1 target...
# /home/malte/github.com/protocolbuffers/protobuf/src/google/protobuf/BUILD.bazel:548:11
cc_library(
  name = "protobuf",
  visibility = ["//:__subpackages__"],
  tags = ["__CC_RULES_MIGRATION_DO_NOT_USE_WILL_BREAK__"],
  generator_name = "protobuf",
  generator_function = "cc_library",
  generator_location = "src/google/protobuf/BUILD.bazel:548:11",
  srcs = ["//src/google/protobuf:any.cc", "//src/google/protobuf:cpp_features.pb.cc", "//src/google/protobuf:descriptor.cc", "//src/google/protobuf:descriptor.pb.cc", "//src/google/protobuf:descriptor_database.cc", "//src/google/protobuf:dynamic_message.cc", "//src/google/protobuf:extension_set_heavy.cc", "//src/google/protobuf:feature_resolver.cc", "//src/google/protobuf:generated_message_bases.cc", "//src/google/protobuf:generated_message_reflection.cc", "//src/google/protobuf:generated_message_tctable_full.cc", "//src/google/protobuf:generated_message_tctable_gen.cc", "//src/google/protobuf:internal_message_util.cc", "//src/google/protobuf:map_field.cc", "//src/google/protobuf:message.cc", "//src/google/protobuf:reflection_mode.cc", "//src/google/protobuf:reflection_ops.cc", "//src/google/protobuf:service.cc", "//src/google/protobuf:text_format.cc", "//src/google/protobuf:unknown_field_set.cc", "//src/google/protobuf:wire_format.cc"],
  hdrs = ["//src/google/protobuf:cpp_edition_defaults.h", "//src/google/protobuf:cpp_features.pb.h", "//src/google/protobuf:descriptor.h", "//src/google/protobuf:descriptor.pb.h", "//src/google/protobuf:descriptor_database.h", "//src/google/protobuf:descriptor_visitor.h", "//src/google/protobuf:dynamic_message.h", "//src/google/protobuf:feature_resolver.h", "//src/google/protobuf:field_access_listener.h", "//src/google/protobuf:generated_enum_reflection.h", "//src/google/protobuf:generated_message_bases.h", "//src/google/protobuf:generated_message_reflection.h", "//src/google/protobuf:generated_message_tctable_gen.h", "//src/google/protobuf:internal_message_util.h", "//src/google/protobuf:map_entry.h", "//src/google/protobuf:map_field.h", "//src/google/protobuf:map_field_inl.h", "//src/google/protobuf:message.h", "//src/google/protobuf:metadata.h", "//src/google/protobuf:reflection.h", "//src/google/protobuf:reflection_internal.h", "//src/google/protobuf:reflection_mode.h", "//src/google/protobuf:reflection_ops.h", "//src/google/protobuf:service.h", "//src/google/protobuf:text_format.h", "//src/google/protobuf:unknown_field_set.h", "//src/google/protobuf:wire_format.h"],
  strip_include_prefix = "/src",
  linkopts = ["-lpthread", "-lm"],
  copts = ["-DHAVE_ZLIB", "-Woverloaded-virtual", "-Wno-sign-compare", "-Wno-nonnull", "-Werror"],
  deps = ["//src/google/protobuf:internal_visibility", "//src/google/protobuf:port", "//src/google/protobuf:protobuf_lite", "//src/google/protobuf/io:io", "//src/google/protobuf/io:gzip_stream", "//src/google/protobuf/io:printer", "//src/google/protobuf/io:tokenizer", "//src/google/protobuf/stubs:stubs", "//third_party/utf8_range:utf8_validity", "@com_google_absl//absl/algorithm:container", "@com_google_absl//absl/base:base", "@com_google_absl//absl/base:core_headers", "@com_google_absl//absl/base:dynamic_annotations", "@com_google_absl//absl/container:btree", "@com_google_absl//absl/container:flat_hash_map", "@com_google_absl//absl/container:flat_hash_set", "@com_google_absl//absl/functional:any_invocable", "@com_google_absl//absl/functional:function_ref", "@com_google_absl//absl/hash:hash", "@com_google_absl//absl/log:absl_check", "@com_google_absl//absl/log:absl_log", "@com_google_absl//absl/memory:memory", "@com_google_absl//absl/status:status", "@com_google_absl//absl/status:statusor", "@com_google_absl//absl/strings:strings", "@com_google_absl//absl/strings:cord", "@com_google_absl//absl/strings:internal", "@com_google_absl//absl/strings:str_format", "@com_google_absl//absl/synchronization:synchronization", "@com_google_absl//absl/time:time", "@com_google_absl//absl/types:optional", "@com_google_absl//absl/types:span", "@com_google_absl//absl/types:variant"],
)
# Rule protobuf instantiated at (most recent call last):
#   /home/malte/github.com/protocolbuffers/protobuf/src/google/protobuf/BUILD.bazel:548:11                     in <toplevel>
#   /home/ubuntu/.cache/bazel/_bazel_1000/ff8dab21d856440f7740b409450f754d/external/rules_cc/cc/defs.bzl:83:22 in cc_library
# Rule cc_library defined at (most recent call last):
#   /virtual_builtins_bzl/common/cc/cc_library.bzl:612:18 in <toplevel>

INFO: Elapsed time: 0.077s, Critical Path: 0.00s
INFO: 0 processes.
INFO: Build completed successfully, 0 total actions
```
Issue was fixed in protobuf v28 and newer: https://github.com/protocolbuffers/protobuf/commit/f5a1b178ad52c3e64da40caceaa4ca9e51045cb4
envoy 1.32.0 (the version currently in nixpkgs) [uses protobuf v26.1](https://github.com/envoyproxy/envoy/blob/86dc7ef91ca15fb4957a74bd599397413fc26a24/bazel/repository_locations.bzl#L3C21-L3C25).
main and 1.33.x (still to be released) will have [newer protobuf](https://github.com/envoyproxy/envoy/commit/0b551a85b3fd5a425ee468209cf68d7ccc4fd3dd).

Additionally, envoy itself can be tweaked to be more tame on the GCC errors, which is done in patch 6.

I implemented [a fix here](https://github.com/malt3/nixpkgs/commit/6177db82f16a64d7c38dfa537e654d7ea57c7688). Feel free to incorporate this in your PR in whatever way works best (including squashing).

## TODO:

- [x] Update linux-aarch64 hash
