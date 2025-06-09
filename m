From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: 3.1.0 -> 3.3.1
Date: Mon, 09 Jun 2025 08:47:58 +0000
Message-ID: <414862.c2955108419@nixpkgs.nixlore.dev>
In-Reply-To: <414862@nixpkgs.nixlore.dev>
References: <414862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414862#issuecomment-2955108419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
FAILED: lib/Analysis/CMakeFiles/TritonAnalysis.dir/AxisInfo.cpp.o
/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++ -DGTEST_HAS_RTTI=0 -I/build/source/python/build/cmake.linux-x86_64-cpython-3.12/lib/Analysis -I/build/source/lib/Analysis -I/build/source/include -I/build/source/. -I/nix/store/gaj5ibzfipyjgll4p65h48956dl28ddq-triton-llvm-19.1.0-rc1/include -I/build/source/python/build/cmake.linux-x86_64-cpython-3.12/include -I/build/source/third_party -I/buil>
In file included from /build/source/include/triton/Analysis/AxisInfo.h:8,
                 from /build/source/lib/Analysis/AxisInfo.cpp:6:
/build/source/include/triton/Analysis/Utility.h: In lambda function:
/build/source/include/triton/Analysis/Utility.h:359:31: error: ‘class mlir::CallOpInterface’ has no member named ‘resolveCallableInTable’; did you mean ‘resolveCallable’?
  359 |         auto *callee = callOp.resolveCallableInTable(&symbolTable);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
      |                               resolveCallable
/build/source/include/triton/Analysis/AxisInfo.h: In lambda function:
/build/source/include/triton/Analysis/AxisInfo.h:185:20: error: ‘class mlir::CallOpInterface’ has no member named ‘resolveCallableInTable’; did you mean ‘resolveCallable’?
  185 |             callOp.resolveCallableInTable(&symbolTable));
      |                    ^~~~~~~~~~~~~~~~~~~~~~
      |                    resolveCallable
/build/source/lib/Analysis/AxisInfo.cpp: At global scope:
/build/source/lib/Analysis/AxisInfo.cpp:199:3: error: conflicting return type specified for ‘virtual mlir::LogicalResult mlir::triton::{anonymous}::AxisInfoAnalysis::visitOperation(mlir::Operation*, llvm::ArrayRef<const mlir::dataflow::Lattice<mlir::triton::AxisInfo>*>, llvm::ArrayRef<mlir::dataflow::Lattice<mlir::triton::AxisInfo>*>)’
  199 |   visitOperation(Operation *op,
      |   ^~~~~~~~~~~~~~
In file included from /build/source/include/triton/Analysis/AxisInfo.h:4:
/nix/store/gaj5ibzfipyjgll4p65h48956dl28ddq-triton-llvm-19.1.0-rc1/include/mlir/Analysis/DataFlow/SparseAnalysis.h:280:16: note: overridden function is ‘void mlir::dataflow::SparseForwardDataFlowAnalysis<StateT>::visitOperation(mlir::Operation*, llvm::ArrayRef<const StateT*>, llvm::ArrayRef<U*>) [with StateT = mlir::dataflow::Lattice<mlir::triton::AxisInfo>]’
  280 |   virtual void visitOperation(Operation *op, ArrayRef<const StateT *> operands,
      |                ^~~~~~~~~~~~~~
/build/source/lib/Analysis/AxisInfo.cpp: In member function ‘virtual void mlir::triton::{anonymous}::AxisInfoAnalysis::setToEntryState(mlir::dataflow::Lattice<mlir::triton::AxisInfo>*)’:
/build/source/lib/Analysis/AxisInfo.cpp:176:66: error: ‘class mlir::dataflow::Lattice<mlir::triton::AxisInfo>’ has no member named ‘getAnchor’
  176 |                      AxisInfo::getPessimisticValueState(lattice->getAnchor())));
      |                                                                  ^~~~~~~~~
/build/source/lib/Analysis/AxisInfo.cpp: In member function ‘void mlir::triton::{anonymous}::AxisInfoAnalysis::visitForOpInductionVar(mlir::scf::ForOp, llvm::ArrayRef<mlir::dataflow::Lattice<mlir::triton::AxisInfo>*>)’:
/build/source/lib/Analysis/AxisInfo.cpp:1104:32: error: ‘getProgramPointAfter’ was not declared in this scope; did you mean ‘getProgramPoint’?
 1104 |   ProgramPoint *programPoint = getProgramPointAfter(op);
      |                                ^~~~~~~~~~~~~~~~~~~~
      |                                getProgramPoint
/build/source/lib/Analysis/AxisInfo.cpp:1106:28: error: cannot convert ‘mlir::ProgramPoint*’ to ‘mlir::ProgramPoint’
 1106 |       getLatticeElementFor(programPoint, op.getLowerBound())->getValue();
      |                            ^~~~~~~~~~~~
      |                            |
      |                            mlir::ProgramPoint*
/nix/store/gaj5ibzfipyjgll4p65h48956dl28ddq-triton-llvm-19.1.0-rc1/include/mlir/Analysis/DataFlow/SparseAnalysis.h:314:51: note:   initializing argument 1 of ‘const StateT* mlir::dataflow::SparseForwardDataFlowAnalysis<StateT>::getLatticeElementFor(mlir::ProgramPoint, mlir::Value) [with StateT = mlir::dataflow::Lattice<mlir::triton::AxisInfo>]’
  314 |   const StateT *getLatticeElementFor(ProgramPoint point, Value value) {
      |                                      ~~~~~~~~~~~~~^~~~~
/build/source/lib/Analysis/AxisInfo.cpp:1108:28: error: cannot convert ‘mlir::ProgramPoint*’ to ‘mlir::ProgramPoint’
 1108 |       getLatticeElementFor(programPoint, op.getStep())->getValue();
      |                            ^~~~~~~~~~~~
      |                            |
      |                            mlir::ProgramPoint*
```
