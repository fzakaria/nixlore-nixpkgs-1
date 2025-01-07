From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] arrow-cpp: 18.0.0 -> 18.1.0; add boost 187 patch
Date: Tue, 07 Jan 2025 20:30:33 +0000
Message-ID: <371824.c2576166195@nixpkgs.nixlore.dev>
In-Reply-To: <371824@nixpkgs.nixlore.dev>
References: <371824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371824#issuecomment-2576166195
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the error is
```
FAILED: src/arrow/CMakeFiles/arrow_testing_objlib.dir/testing/process.cc.o
/nix/store/cfncx7a496zhh9f98qdzidq3shzl1an9-gcc-wrapper-14-20241116/bin/g++ -DARROW_EXTRA_ERROR_CONTEXT -DARROW_HAVE_RUNTIME_AVX2 -DARROW_HAVE_RUNTIME_AVX512 -DARROW_HAVE_RUNTIME_BMI2 -DARROW_HAVE_RUNTIME_SSE4_2 -DARROW_HAVE_SSE4_2 -DAR>
/build/source/cpp/src/arrow/testing/process.cc:88:18: error: 'BOOST_PROCESS_V2_ASIO_NAMESPACE' is not a namespace-name
   88 | namespace asio = BOOST_PROCESS_V2_ASIO_NAMESPACE;
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/cpp/src/arrow/testing/process.cc:246:3: error: 'asio' does not name a type
  246 |   asio::io_context ctx_;
      |   ^~~~
/build/source/cpp/src/arrow/testing/process.cc: In member function 'arrow::Status arrow::util::Process::Impl::ExecuteV2()':
/build/source/cpp/src/arrow/testing/process.cc:296:30: error: 'ctx_' was not declared in this scope
  296 |         new process::process(ctx_, executable_, args_, env,
      |                              ^~~~
```
Still building this version, no errors yet.
