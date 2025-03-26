From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 26 Mar 2025 22:39:07 +0000
Message-ID: <377785.c2755896543@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2755896543
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tried `aarch64-linux` and got very far (2264/5466 files compiled) but then my setup crashed. I have to try something else.

Hm, I am hitting the same issue (internal compiler error) on non-virtualized HW too :-/

maybe 32 GB of RAM is not enough?

```
In file included from /tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/native/cpu/Activation.cpp:12,                                                        
                 from /tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/build/aten/src/ATen/native/cpu/Activation.cpp.DEFAULT.cpp:1:                                       
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/native/cpu/Activation.cpp: In lambda function:
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/native/cpu/Activation.cpp:89:7: internal compiler error: Segmentation fault                                
   89 |       });                          
      |       ^                            
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/Dispatch.h:202:7: note: in definition of macro ‘AT_DISPATCH_SWITCH’
  202 |       __VA_ARGS__                                                           \
      |       ^~~~~~~~~~~
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/Dispatch.h:73:3: note: in expansion of macro ‘AT_PRIVATE_CASE_TYPE_USING_HINT’
   73 |   AT_PRIVATE_CASE_TYPE_USING_HINT(enum_type, scalar_t, __VA_ARGS__)
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/Dispatch.h:215:3: note: in expansion of macro ‘AT_DISPATCH_CASE’
  215 |   AT_DISPATCH_CASE(at::ScalarType::Double, __VA_ARGS__) \
      |   ^~~~~~~~~~~~~~~~
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/Dispatch.h:219:34: note: in expansion of macro ‘AT_DISPATCH_CASE_FLOATING_TYPES’
  219 |   AT_DISPATCH_SWITCH(TYPE, NAME, AT_DISPATCH_CASE_FLOATING_TYPES(__VA_ARGS__))
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-python3.12-torch-2.6.0.drv-1/pytorch/aten/src/ATen/native/cpu/Activation.cpp:65:5: note: in expansion of macro ‘AT_DISPATCH_FLOATING_TYPES’
   65 |     AT_DISPATCH_FLOATING_TYPES(input.scalar_type(), "log_sigmoid_cpu", [&] {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~
0x1ec327f diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, std::__va_list*, diagnostic_t)
        ???:0                              
0x1ec3aaf internal_error(char const*, ...)
        ???:0                              
0xfa41d3 crash_signal(int)
        ???:0                              
0xdb3c6c mark_jump_label_1(rtx_def*, rtx_insn*, bool, bool)
        ???:0                              
0xdb3e7f mark_jump_label_1(rtx_def*, rtx_insn*, bool, bool)
        ???:0                              
0xdb3e7f mark_jump_label_1(rtx_def*, rtx_insn*, bool, bool)
        ???:0                              
0xdb4067 mark_all_labels(rtx_insn*)
        ???:0                              
0xdb4373 rebuild_jump_labels(rtx_insn*)
        ???:0                              
0xaadf7f (anonymous namespace)::pass_expand::execute(function*)
        ???:0                              
```
