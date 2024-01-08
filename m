From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 08 Jan 2024 11:49:28 +0000
Message-ID: <272838.c1880852383@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1880852383
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally in tensorflow, build crashed twice:

```
[4,740 / 11,931] Compiling tensorflow/python/util/tf_stack.cc; 4s processwrapper-sandbox ... (12 actions running)
ERROR: /private/tmp/nix-build-tensorflow-2.14.0.drv-0/source/tensorflow/core/framework/BUILD:1401:31: Executing genrule //tensorflow/core/framework:attr_value_proto_text_srcs failed: (Segmentation fault): bash failed: error executing command (from target //tensorflow/core/framework:attr_value_proto_text_srcs) /nix/store/rhhkj6hbnz4xwf8x3x17wbi08806ha5g-bash/bin/bash -c ... (remaining 1 argument skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
[4,747 / 11,931] Compiling tensorflow/python/util/tf_stack.cc; 6s processwrapper-sandbox ... (5 actions running)
ERROR: /private/tmp/nix-build-tensorflow-2.14.0.drv-0/source/tensorflow/core/framework/BUILD:1401:31 Middleman _middlemen/_S_Stensorflow_Score_Sframework_Cattr_Uvalue_Uproto_Utext-cc_library-compile failed: (Segmentation fault): bash failed: error executing command (from target //tensorflow/core/framework:attr_value_proto_text_srcs) /nix/store/rhhkj6hbnz4xwf8x3x17wbi08806ha5g-bash/bin/bash -c ... (remaining 1 argument skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
INFO: Elapsed time: 153.285s, Critical Path: 11.99s
INFO: 4752 processes: 3954 internal, 798 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
```

Then:
```
11,969 / 21,770] Compiling tensorflow/core/common_runtime/local_device.cc [for tool]; 7s processwrapper-sandbox ... (12 actions running)
ERROR: /private/tmp/nix-build-tensorflow-2.14.0.drv-0/source/tensorflow/core/framework/BUILD:1401:31: Executing genrule //tensorflow/core/framework:attr_value_proto_text_srcs [for tool] failed: (Segmentation fault): bash failed: error executing command (from target //tensorflow/core/framework:attr_value_proto_text_srcs) /nix/store/rhhkj6hbnz4xwf8x3x17wbi08806ha5g-bash/bin/bash -c ... (remaining 1 argument skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
[11,984 / 21,770] Compiling tensorflow/core/framework/types.cc [for tool]; 0s processwrapper-sandbox
ERROR: /private/tmp/nix-build-tensorflow-2.14.0.drv-0/source/tensorflow/core/framework/BUILD:1401:31 Middleman _middlemen/_S_Stensorflow_Score_Sframework_Cattr_Uvalue_Uproto_Utext-cc_library-compile failed: (Segmentation fault): bash failed: error executing command (from target //tensorflow/core/framework:attr_value_proto_text_srcs) /nix/store/rhhkj6hbnz4xwf8x3x17wbi08806ha5g-bash/bin/bash -c ... (remaining 1 argument skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
INFO: Elapsed time: 593.961s, Critical Path: 18.63s
INFO: 11985 processes: 8521 internal, 3464 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
```

Different places, so... random?
