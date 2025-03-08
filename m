From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Sat, 08 Mar 2025 15:46:45 +0000
Message-ID: <387294.c2708362521@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2708362521
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. The source build needs some more work, converting to draft. Error message for the curious reader:
```
       > Running phase: buildPhase
       > ninja: Entering directory `out/Release'
       > [1/7] COPY ../../third_party/electron_node/deps/zlib/zconf.h gen/node_headers/include/node/zconf.h
       > [2/7] COPY ../../third_party/electron_node/deps/zlib/zlib.h gen/node_headers/include/node/zlib.h
       > [3/7] ACTION //electron:node_version_header(//build/toolchain/linux/unbundle:default)
       > [4/7] ACTION //electron:generate_config_gypi(//build/toolchain/linux/unbundle:default)
       > WARNING: --openssl-no-asm will result in binaries that do not take advantage
       >          of modern CPU cryptographic instructions and will therefore be slower.
       >          Please refer to BUILDING.md
       > WARNING: warnings were emitted in the configure phase
       > INFO: configure completed successfully
       > [5/7] COPY gen/config.gypi gen/node_headers/include/node/config.gypi
       > [6/7] COPY ../../third_party/electron_node/common.gypi gen/node_headers/include/node/common.gypi
       > [7/7] ACTION //electron:generate_node_headers(//build/toolchain/linux/unbundle:default)
       > FAILED: gen/node_headers.json
       > python3 ../../electron/script/node/generate_node_headers.py
       > Traceback (most recent call last):
       >   File "/build/src/out/Release/../../electron/script/node/generate_node_headers.py", line 68, in <module>
       >     options = install.parse_options([
       >               ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/src/third_party/electron_node/tools/install.py", line 419, in parse_options
       >     with open(options.config_gypi_path) as f:
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: '/build/src/out/Testing/gen/config.gypi'
```
