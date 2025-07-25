From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Fri, 25 Jul 2025 18:22:40 +0000
Message-ID: <354755.c3119896839@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3119896839
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I was testing this out with a PlatformIO-based old project of mine, which is a good test-case since it manages the entire toolchain semi-hermetically, kinda like nix. clangd works perfectly fine on it as long as I use the `clang-unwrapped` package and explicitly point out the compiler's resource-dir, which is the workaround I mention in my original issue:
```
CompileFlags:
  Add:
    - -resource-dir=./.platformio/packages/toolchain-gccarmnoneeabi/lib/gcc/arm-none-eabi/14.2.1
```
My hope was that this branch's `clang-tools` would essentially mimick the behavior of `clang-unwrapped` when given the `--query-driver` flag, but that's not the case. Here are some of the errors that show up:
https://github.com/user-attachments/assets/9323f315-9910-4138-8cd3-ba880383e9af
https://github.com/user-attachments/assets/ca232b09-3edf-4cd7-9206-16b8b93442c8

These don't show up at all with my previous workaround, so the fix seems like an overall downgrade. I find it interesting that `clangd` still knows about the nix store, given it points at it in the error messages, which I thought was supposed to not be the case in this PR?

For reference, here are the errors reported by the normal nixpkgs `clang-tools`:
https://github.com/user-attachments/assets/eb43aa45-3b49-45df-9c32-abec7e373a6c
https://github.com/user-attachments/assets/d6ccb670-89f4-4927-9ccd-8b704becec81

And yes, those are different screenshots. Seems that the errors are exactly the same, so the fix isn't really working?

Here are the logs generated from my editor's (helix) lsp implementation:

`llvmPackages_19.clang-unwrapped` + `resource-dirs`
<pre>
"I[15:17:09.247] clangd version 19.1.7\n"
"I[15:17:09.248] Features: mac\n"
"I[15:17:09.248] PID: 6068\n"
"I[15:17:09.248] Working directory: /Users/vini/work/[REDACTED]\n"
"I[15:17:09.248] argv[0]: /nix/store/g6xdvg1v2bglaam1rbl60plzdp9n928x-clang-19.1.7/bin/clangd\n"
"I[15:17:09.248] argv[1]: --query-driver=**\n"
"I[15:17:09.248] argv[2]: --header-insertion=never\n"
"I[15:17:09.248] argv[3]: --clang-tidy\n"
"I[15:17:09.248] argv[4]: --background-index\n"
"I[15:17:09.248] Starting LSP over stdin/stdout\n"
"I[15:17:09.250] <-- initialize(0)\n"
"I[15:17:09.284] --> reply:initialize(0) 34 ms\n"
"I[15:17:09.285] <-- initialized\n"
"I[15:17:09.285] <-- textDocument/didOpen\n"
"I[15:17:09.537] System includes extractor: successfully executed /nix/store/g6xdvg1v2bglaam1rbl60plzdp9n928x-clang-19.1.7/bin/clang\n"
"\tgot includes: \"/nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include, /nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks (framework directory)\"\n"
"\tgot target: \"x86_64-apple-darwin22.6.0\"\n"
"I[15:17:09.540] --> textDocument/publishDiagnostics\n"
"I[15:17:09.540] --> textDocument/publishDiagnostics\n"
"I[15:17:09.547] Loaded compilation database from /Users/vini/work/[REDACTED]/compile_commands.json\n"
"I[15:17:09.556] --> window/workDoneProgress/create(0)\n"
"I[15:17:09.556] Enqueueing 589 commands for indexing\n"
"I[15:17:09.556] <-- reply(0)\n"
"I[15:17:09.556] --> $/progress\n"
"I[15:17:09.556] --> $/progress\n"
"I[15:17:09.570] System includes extractor: successfully executed /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/arm-none-eabi-g++\n"
"\tgot includes: \"/Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/arm-none-eabi, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/backward, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/include-fixed, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include\"\n"
"\tgot target: \"arm-none-eabi\"\n"
</pre>

This PR
<pre>
"I[15:13:19.725] clangd version 19.1.6\n"
"I[15:13:19.726] Features: mac\n"
"I[15:13:19.726] PID: 5516\n"
"I[15:13:19.726] Working directory: /Users/vini/work/[REDACTED]\n"
"I[15:13:19.726] argv[0]: /nix/store/m8zxrabix7rdyfd5lhyiz44pnlsdz48b-clang-tools-19.1.6/bin/clangd-unwrapped\n"
"I[15:13:19.726] argv[1]: --query-driver=**\n"
"I[15:13:19.726] argv[2]: --header-insertion=never\n"
"I[15:13:19.726] argv[3]: --clang-tidy\n"
"I[15:13:19.726] argv[4]: --background-index\n"
"I[15:13:19.726] Starting LSP over stdin/stdout\n"
"I[15:13:19.728] <-- initialize(0)\n"
"I[15:13:19.795] --> reply:initialize(0) 67 ms\n"
"I[15:13:19.796] <-- initialized\n"
"I[15:13:19.796] <-- textDocument/didOpen\n"
"I[15:13:20.389] System includes extractor: successfully executed /nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/clang\n"
"\tgot includes: \"/nix/store/zvsvpabmbi49sczlbhn7908g1c1qphdg-python3-3.13.5/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include, /nix/store/5picgakw2hj8bw6phxsmgdwgb87hkhgy-compiler-rt-libc-19.1.7-dev/include, /nix/store/ay9x8896ai0iasciz3j3gqrhzr2gwn3g-libiconv-109-dev/include, /nix/store/dgzih5scbrwar0a74yky6crfl0npb7h5-libresolv-83-dev/include, /nix/store/wpvpjx8fgh0mqqsf51ki9cd4rybvnbv7-libsbuf-14.1.0-dev/include, /nix/store/bma7agyhp7yai8i53aisvwrl8mg8nzcc-cups-headers-2.4.12/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include/c++/v1, /nix/store/icz7h6qd37drf5gi8512w3xi7cnfqzhq-libcxx-19.1.6-dev/include/c++/v1, /nix/store/mmpbr6divacv8xiyazmk1d5630y98ry2-libSystem-B/include, /nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include, /nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks (framework directory), /nix/store/5m5n0p7zs9l7jjk62vz3fhh8ja6gvpzy-libSystem-B/include\"\n"
"\tgot target: \"x86_64-apple-darwin\"\n"
"I[15:13:20.393] --> textDocument/publishDiagnostics\n"
"I[15:13:20.393] --> textDocument/publishDiagnostics\n"
"I[15:13:20.400] Loaded compilation database from /Users/vini/work/[REDACTED]/compile_commands.json\n"
"I[15:13:20.410] --> window/workDoneProgress/create(0)\n"
"I[15:13:20.410] Enqueueing 589 commands for indexing\n"
"I[15:13:20.410] <-- reply(0)\n"
"I[15:13:20.410] --> $/progress\n"
"I[15:13:20.410] --> $/progress\n"
"I[15:13:20.521] System includes extractor: successfully executed /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/arm-none-eabi-g++\n"
"\tgot includes: \"/nix/store/zvsvpabmbi49sczlbhn7908g1c1qphdg-python3-3.13.5/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include, /nix/store/5picgakw2hj8bw6phxsmgdwgb87hkhgy-compiler-rt-libc-19.1.7-dev/include, /nix/store/ay9x8896ai0iasciz3j3gqrhzr2gwn3g-libiconv-109-dev/include, /nix/store/dgzih5scbrwar0a74yky6crfl0npb7h5-libresolv-83-dev/include, /nix/store/wpvpjx8fgh0mqqsf51ki9cd4rybvnbv7-libsbuf-14.1.0-dev/include, /nix/store/bma7agyhp7yai8i53aisvwrl8mg8nzcc-cups-headers-2.4.12/include, /nix/store/icz7h6qd37drf5gi8512w3xi7cnfqzhq-libcxx-19.1.6-dev/include/c++/v1, /nix/store/mmpbr6divacv8xiyazmk1d5630y98ry2-libSystem-B/include, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/arm-none-eabi, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/backward, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/include-fixed, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include\"\n"
"\tgot target: \"arm-none-eabi\"\n"
</pre>

Nixpkgs clang-tools
<pre>
"I[14:58:50.067] clangd version 19.1.7\n"
"I[14:58:50.068] Features: mac\n"
"I[14:58:50.068] PID: 4003\n"
"I[14:58:50.068] Working directory: /Users/vini/work/[REDACTED]\n"
"I[14:58:50.068] argv[0]: /nix/store/kpnnkdplph4dpj8f2hklxn2kjczkv7la-clang-tools-19.1.7/bin/clangd\n"
"I[14:58:50.068] argv[1]: --query-driver=**\n"
"I[14:58:50.068] argv[2]: --header-insertion=never\n"
"I[14:58:50.068] argv[3]: --clang-tidy\n"
"I[14:58:50.068] argv[4]: --background-index\n"
"I[14:58:50.068] Starting LSP over stdin/stdout\n"
"I[14:58:50.069] <-- initialize(0)\n"
"I[14:58:50.140] --> reply:initialize(0) 71 ms\n"
"I[14:58:50.140] <-- initialized\n"
"I[14:58:50.140] <-- textDocument/didOpen\n"
"I[14:58:50.508] System includes extractor: successfully executed /nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/clang\n"
"\tgot includes: \"/nix/store/zvsvpabmbi49sczlbhn7908g1c1qphdg-python3-3.13.5/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include, /nix/store/5picgakw2hj8bw6phxsmgdwgb87hkhgy-compiler-rt-libc-19.1.7-dev/include, /nix/store/ay9x8896ai0iasciz3j3gqrhzr2gwn3g-libiconv-109-dev/include, /nix/store/dgzih5scbrwar0a74yky6crfl0npb7h5-libresolv-83-dev/include, /nix/store/wpvpjx8fgh0mqqsf51ki9cd4rybvnbv7-libsbuf-14.1.0-dev/include, /nix/store/bma7agyhp7yai8i53aisvwrl8mg8nzcc-cups-headers-2.4.12/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include/c++/v1, /nix/store/5m5n0p7zs9l7jjk62vz3fhh8ja6gvpzy-libSystem-B/include, /nix/store/aiaghsnr4a7aqy5rxfwjsjsmq1x5060x-clang-wrapper-19.1.7/resource-root/include, /nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include, /nix/store/d3n34jhhjjicwlpic4c4gb1w2s69259l-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks (framework directory)\"\n"
"\tgot target: \"x86_64-apple-darwin\"\n"
"I[14:58:50.510] --> textDocument/publishDiagnostics\n"
"I[14:58:50.519] Loaded compilation database from /Users/vini/work/[REDACTED]/compile_commands.json\n"
"I[14:58:50.529] --> window/workDoneProgress/create(0)\n"
"I[14:58:50.529] Enqueueing 589 commands for indexing\n"
"I[14:58:50.529] <-- reply(0)\n"
"I[14:58:50.529] --> $/progress\n"
"I[14:58:50.529] --> $/progress\n"
"I[14:58:50.658] System includes extractor: successfully executed /Users/vini/[REDACTED]/firmware/.platformio/packages/toolchain-gccarmnoneeabi/bin/arm-none-eabi-g++\n"
"\tgot includes: \"/nix/store/zvsvpabmbi49sczlbhn7908g1c1qphdg-python3-3.13.5/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include, /nix/store/5picgakw2hj8bw6phxsmgdwgb87hkhgy-compiler-rt-libc-19.1.7-dev/include, /nix/store/ay9x8896ai0iasciz3j3gqrhzr2gwn3g-libiconv-109-dev/include, /nix/store/dgzih5scbrwar0a74yky6crfl0npb7h5-libresolv-83-dev/include, /nix/store/wpvpjx8fgh0mqqsf51ki9cd4rybvnbv7-libsbuf-14.1.0-dev/include, /nix/store/bma7agyhp7yai8i53aisvwrl8mg8nzcc-cups-headers-2.4.12/include, /nix/store/hd3k033zj1k88xsib6jykwqvpqkrpkdh-libcxx-19.1.7-dev/include/c++/v1, /nix/store/5m5n0p7zs9l7jjk62vz3fhh8ja6gvpzy-libSystem-B/include, /nix/store/aiaghsnr4a7aqy5rxfwjsjsmq1x5060x-clang-wrapper-19.1.7/resource-root/include, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1, /Users/vini/work/[REDACTED]/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/arm-none-eabi, /Users/vini/[REDACTED]/firmware/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include/c++/14.2.1/backward, /Users/vini/[REDACTED]/firmware/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/include-fixed, /Users/vini/[REDACTED]/firmware/.platformio/packages/toolchain-gccarmnoneeabi/bin/../lib/gcc/arm-none-eabi/14.2.1/../../../../arm-none-eabi/include\"\n"
"\tgot target: \"arm-none-eabi\"\n"
</pre>

I'm not fully sure what to make of that since I'm not familiar with LLVM but the thing that jumps out to me is that the first one is much shorter than the other two, presumably because it doesn't have the `CPATH` stuff.

Anyways, hopes this helps! Hopefully we can land on a good fix!
