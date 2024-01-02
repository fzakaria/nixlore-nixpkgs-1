From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.1.2
Date: Tue, 02 Jan 2024 17:39:06 +0000
Message-ID: <274395.c1874337652@nixpkgs.nixlore.dev>
In-Reply-To: <274395@nixpkgs.nixlore.dev>
References: <274395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274395#issuecomment-1874337652
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why but on latest master, I'm getting a segfault trying to build torch (with cudaSupport)
```
[5307/6573] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/torch/csrc/aut
ograd/generated/TraceType_2.cpp.o
torch> FAILED: caffe2/CMakeFiles/torch_cpu.dir/__/torch/csrc/autograd/generated/TraceTyp
e_2.cpp.o
torch> /nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/g++ -DAT_PER_O
PERATOR_HEADERS -DBUILD_ONEDNN_GRAPH -DCAFFE2_BUILD_MAIN_LIB -DCPUINFO_SUPPORTED_PLATFOR
M=1 -DFMT_HEADER_ONLY=1 -DFXDIV_USE_INLINE_ASSEMBLY=0 -DHAVE_MALLOC_USABLE_SIZE=1 -DHAVE
torch> In file included from /build/source/torch/library.h:68,
torch>                  from /build/source/torch/csrc/autograd/generated/TraceType_2.cpp
torch> /build/source/aten/src/ATen/core/op_registration/op_registration.h: In function ‘
torch> /build/source/aten/src/ATen/core/op_registration/op_registration.h:28:33: interna
torch>    28 | std::unique_ptr<FunctionSchema> inferFunctionSchemaFromFunctor() {
torch>       |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
torch> 0x1bacaf7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char c
torch>  ???:0
torch> 0x1bad947 internal_error(char const*, ...)
torch>  ???:0
torch> 0xddc3bf crash_signal(int)
torch>  ???:0
torch> 0x9439e3 ggc_set_mark(void const*)
torch>  ???:0
torch> 0x8951e7 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x8956fd gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896103 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x8961eb gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896339 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x8960aa gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x895b7e gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x89570b gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896ebd gt_ggc_mx_lang_decl(void*) [clone .part.0]
torch>  ???:0
torch> 0x896d29 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x8960aa gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896339 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x8960aa gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x895ffc gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896072 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> 0x896042 gt_ggc_mx_lang_tree_node(void*)
torch>  ???:0
torch> Please submit a full bug report, with preprocessed source (by using -freport-bug)
torch> Please include the complete backtrace with any bug report.
torch> See <https://gcc.gnu.org/bugs/> for instructions.
torch> [5320/6573] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/torch/csrc/laz
y/generated/LazyNativeFunctions.cpp.ocpp.o
```
