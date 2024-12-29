From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable fixed derviation in bazel projects (w/ bzlmod)
Date: Sun, 29 Dec 2024 16:10:47 +0000
Message-ID: <369091.c2564770125@nixpkgs.nixlore.dev>
In-Reply-To: <369091@nixpkgs.nixlore.dev>
References: <369091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369091#issuecomment-2564770125
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the most likely culprits:
```
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    cxx_builtin_include_directories = ["/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include-fixed",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0/x86_64-unknown-linux-gnu",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0/backward"],
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    tool_paths = {"ar": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ar",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "ld": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ld",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "cpp": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/cpp",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "gcc": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "dwp": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/dwp",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "gcov": "/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/bin/gcov",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "nm": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/nm",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "objcopy": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/objcopy",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "objdump": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/objdump",
bazel_tools~cc_configure_extension~local_config_cc/BUILD:        "strip": "/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/strip"},
bazel_tools~cc_configure_extension~local_config_cc/BUILD:    "-B/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin",
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:that /nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc reported. This file is a dependency of every compilation action and
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include-fixed
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0/x86_64-unknown-linux-gnu
bazel_tools~cc_configure_extension~local_config_cc/builtin_include_directory_paths:/nix/store/4krab2h0hd4wvxxmscxrw21pl77j4i7j-gcc-13.3.0/include/c++/13.3.0/backward
bazel_tools~cc_configure_extension~local_config_cc/cc_wrapper.sh:#!/nix/store/80gfkdqvxhlz7v4cvwjhfb3kkp8fmir0-bash/bin/bash
bazel_tools~cc_configure_extension~local_config_cc/cc_wrapper.sh:/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc "$@"
bazel_tools~sh_configure_extension~local_config_sh/BUILD:    path = "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash",
rules_java~5.5.1~toolchains~local_jdk/BUILD.bazel:    java_home = "/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/lib/openjdk",
```

It looks like there is already some mechanism to prune the external folder from the "local" bazel-generated repos:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix#L153C1-L160C1

It might be a matter of just deleting the right folders since they might not be matched in the current logic.
