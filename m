From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.87.0 -> 1.93.1
Date: Wed, 20 Nov 2024 18:02:20 +0000
Message-ID: <357594.c2489237584@nixpkgs.nixlore.dev>
In-Reply-To: <357594@nixpkgs.nixlore.dev>
References: <357594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357594#issuecomment-2489237584
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build with the correct hash and got some failing tests:
```
********************
Testing:  0.. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90..
********************
Failed Tests (3):
  CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Compose.fir
  CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Simple2.fir
  CIRCT :: Dialect/FIRRTL/extract-instances.mlir


Testing Time: 8.57s

Total Discovered Tests: 869
  Unsupported      :  23 (2.65%)
  Passed           : 837 (96.32%)
  Expectedly Failed:   6 (0.69%)
  Failed           :   3 (0.35%)
```
There are some segfaults:
```
 #9 0x00007ffff5e36859 mlir::detail::OpToOpPassAdaptor::runPipeline(mlir::OpPassManager&, mlir::Operation*, mlir::AnalysisManager, bool, un
#10 0x00007ffff5e37773 mlir::PassManager::run(mlir::Operation*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libM
#11 0x000000000041ca1b processBuffer(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, llvm::SourceMgr&, std::option
#12 0x000000000041d6fe processInputSplit(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, std::unique_ptr<llvm::Mem
#13 0x000000000040f75f main (/build/source/build/bin/firtool+0x40f75f)
#14 0x00007ffff521e27e __libc_start_call_main (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a27e)
#15 0x00007ffff521e339 __libc_start_main@GLIBC_2.2.5 (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a339)
#16 0x000000000040f935 _start (/build/source/build/bin/firtool+0x40f935)
/build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Simple2.fir.script: line 7: 13325 Segmentation fault      (core dump

--

********************
Testing:  0.. 10.. 20..
FAIL: CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Compose.fir (266 of 869)
******************** TEST 'CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Compose.fir' FAILED ********************
Exit Code: 139

Command Output (stderr):
--
RUN: at line 3: rm -rf /build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Compose.fir.tmp
+ rm -rf /build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Compose.fir.tmp
RUN: at line 4: /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog --emit-omir -o=/build/source/b
+ /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog --emit-omir -o=/build/source/build/test/Dial
PLEASE submit a bug report to https://github.com/llvm/circt and include the crash backtrace.
Stack dump:
0.      Program arguments: /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog --emit-omir -o=/bui
 #0 0x00007ffff5945ace llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-l
 #1 0x00007ffff5942f0b SignalHandler(int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libLLVMSupport.so.20.0git+
 #2 0x00007ffff5234620 __restore_rt (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x40620)
 #3 0x00007ffff7c6b06c (anonymous namespace)::ExtractInstancesPass::createTraceFiles(circt::firrtl::ClassOp&) ExtractInstances.cpp:0:0
 #4 0x00007ffff7c746ed (anonymous namespace)::ExtractInstancesPass::runOnOperation() ExtractInstances.cpp:0:0
 #5 0x00007ffff5e3635e mlir::detail::OpToOpPassAdaptor::run(mlir::Pass*, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int) (/nix
 #6 0x00007ffff5e36859 mlir::detail::OpToOpPassAdaptor::runPipeline(mlir::OpPassManager&, mlir::Operation*, mlir::AnalysisManager, bool, un
 #7 0x00007ffff5e35840 mlir::detail::OpToOpPassAdaptor::runOnOperationAsyncImpl(bool) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-ll
 #8 0x00007ffff5e3607e mlir::detail::OpToOpPassAdaptor::run(mlir::Pass*, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int) (/nix
 #9 0x00007ffff5e36859 mlir::detail::OpToOpPassAdaptor::runPipeline(mlir::OpPassManager&, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int, mlir::PassInstrumentor*, mlir::PassInstrumentation::PipelineParentInfo const*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x22859)
#10 0x00007ffff5e37773 mlir::PassManager::run(mlir::Operation*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x23773)
#11 0x000000000041ca1b processBuffer(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, llvm::SourceMgr&, std::optional<std::unique_ptr<llvm::ToolOutputFile, std::default_delete<llvm::ToolOutputFile>>>&) firtool.cpp:0:0
#12 0x000000000041d6fe processInputSplit(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, std::unique_ptr<llvm::MemoryBuffer, std::default_delete<llvm::MemoryBuffer>>, std::optional<std::unique_ptr<llvm::ToolOutputFile, std::default_delete<llvm::ToolOutputFile>>>&) firtool.cpp:0:0
#13 0x000000000040f75f main (/build/source/build/bin/firtool+0x40f75f)
#14 0x00007ffff521e27e __libc_start_call_main (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a27e)
#15 0x00007ffff521e339 __libc_start_main@GLIBC_2.2.5 (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a339)
#16 0x000000000040f935 _start (/build/source/build/bin/firtool+0x40f935)
/build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Compose.fir.script: line 11: 13305 Segmentation fault      (core dumped) /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog --emit-omir -o=/build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Compose.fir.tmp /build/source/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Compose.fir
```
```
FAIL: CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Simple2.fir (265 of 869)
******************** TEST 'CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Simple2.fir' FAILED ********************
Exit Code: 139

Command Output (stderr):
--
RUN: at line 3: rm -rf /build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Simple2.fir.tmp
+ rm -rf /build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Simple2.fir.tmp
RUN: at line 4: /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog -o=/build/source/build/test/Di
+ /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog -o=/build/source/build/test/Dialect/FIRRTL/S
PLEASE submit a bug report to https://github.com/llvm/circt and include the crash backtrace.
Stack dump:
0.      Program arguments: /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog -o=/build/source/bu
 #0 0x00007ffff5945ace llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-l
 #1 0x00007ffff5942f0b SignalHandler(int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libLLVMSupport.so.20.0git+
 #2 0x00007ffff5234620 __restore_rt (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x40620)
 #3 0x00007ffff7c6b06c (anonymous namespace)::ExtractInstancesPass::createTraceFiles(circt::firrtl::ClassOp&) ExtractInstances.cpp:0:0
 #4 0x00007ffff7c746ed (anonymous namespace)::ExtractInstancesPass::runOnOperation() ExtractInstances.cpp:0:0
 #5 0x00007ffff5e3635e mlir::detail::OpToOpPassAdaptor::run(mlir::Pass*, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x2235e)
 #6 0x00007ffff5e36859 mlir::detail::OpToOpPassAdaptor::runPipeline(mlir::OpPassManager&, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int, mlir::PassInstrumentor*, mlir::PassInstrumentation::PipelineParentInfo const*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x22859)
 #7 0x00007ffff5e35840 mlir::detail::OpToOpPassAdaptor::runOnOperationAsyncImpl(bool) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x21840)
 #8 0x00007ffff5e3607e mlir::detail::OpToOpPassAdaptor::run(mlir::Pass*, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x2207e)
 #9 0x00007ffff5e36859 mlir::detail::OpToOpPassAdaptor::runPipeline(mlir::OpPassManager&, mlir::Operation*, mlir::AnalysisManager, bool, unsigned int, mlir::PassInstrumentor*, mlir::PassInstrumentation::PipelineParentInfo const*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x22859)
#10 0x00007ffff5e37773 mlir::PassManager::run(mlir::Operation*) (/nix/store/khzvb5gx9cksklr76z3swn7j2d51gvqq-circt-llvm-1.93.1-lib/lib/libMLIRPass.so.20.0git+0x23773)
#11 0x000000000041ca1b processBuffer(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, llvm::SourceMgr&, std::optional<std::unique_ptr<llvm::ToolOutputFile, std::default_delete<llvm::ToolOutputFile>>>&) firtool.cpp:0:0
#12 0x000000000041d6fe processInputSplit(mlir::MLIRContext&, circt::firtool::FirtoolOptions&, mlir::TimingScope&, std::unique_ptr<llvm::MemoryBuffer, std::default_delete<llvm::MemoryBuffer>>, std::optional<std::unique_ptr<llvm::ToolOutputFile, std::default_delete<llvm::ToolOutputFile>>>&) firtool.cpp:0:0
#13 0x000000000040f75f main (/build/source/build/bin/firtool+0x40f75f)
#14 0x00007ffff521e27e __libc_start_call_main (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a27e)
#15 0x00007ffff521e339 __libc_start_main@GLIBC_2.2.5 (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x2a339)
#16 0x000000000040f935 _start (/build/source/build/bin/firtool+0x40f935)
/build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Simple2.fir.script: line 7: 13325 Segmentation fault      (core dumped) /build/source/build/bin/firtool --repl-seq-mem --repl-seq-mem-file=mems.conf --split-verilog -o=/build/source/build/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Output/Simple2.fir.tmp /build/source/test/Dialect/FIRRTL/SFCTests/ExtractSeqMems/Simple2.fir
```
Would it be worth reporting that to upstream?
