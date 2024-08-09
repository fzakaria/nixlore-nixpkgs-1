From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20240116.2 -> 20240722.0
Date: Fri, 09 Aug 2024 11:28:26 +0000
Message-ID: <331612.c2277737802@nixpkgs.nixlore.dev>
In-Reply-To: <331612@nixpkgs.nixlore.dev>
References: <331612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331612#issuecomment-2277737802
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke onnxruntime, but downgrading it to 202401 does not fix it and gtest does not consume abseil-cpp, so I'm not sure where to apply a fix.

```
onnxruntime> In file included from /nix/store/b98gmgf0hv1fmwk6sff5q316mpd8h169-source/googletest/include/gtest/gtest-assertion-result.h:46,
onnxruntime>                  from /nix/store/b98gmgf0hv1fmwk6sff5q316mpd8h169-source/googletest/include/gtest/gtest.h:64,
onnxruntime>                  from /build/source/onnxruntime/test/util/file_util.cc:3:
onnxruntime> /nix/store/b98gmgf0hv1fmwk6sff5q316mpd8h169-source/googletest/include/gtest/gtest-message.h:62:10: fatal error: absl/strings/internal/has_absl_stringify.h: No such file or directory
onnxruntime>    62 | #include "absl/strings/internal/has_absl_stringify.h"
onnxruntime>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
onnxruntime> compilation terminated.
onnxruntime> make[2]: *** [CMakeFiles/onnxruntime_test_utils.dir/build.make:104: CMakeFiles/onnxruntime_test_utils.dir/build/source/onnxruntime/test/util/file_util.cc.o] Error 1
onnxruntime> make[2]: *** Waiting for unfinished jobs....
```

https://hydra.nixos.org/build/268810809
