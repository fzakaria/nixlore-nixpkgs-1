From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 23 Jul 2024 17:30:56 +0000
Message-ID: <329450.c2245835019@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2245835019
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`open = true` failed to build for me atleast.

Details
```nix

nvidia-open> make -C src/nvidia
nvidia-open> make -C src/nvidia-modeset
nvidia-open> make[1]: Entering directory '/build/source/src/nvidia'
nvidia-open> make[1]: Entering directory '/build/source/src/nvidia-modeset'
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/maxwell_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/pascal_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/volta_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/turing_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/ampere_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/hopper_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/blackwell_shaders.xz
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/shared/nvstatus/nvstatus.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF32UI.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF16UI.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF64UI.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_f32UIToCommonNaN.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_f64UIToCommonNaN.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_propagateNaNF32UI.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_propagateNaNF64UI.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/softfloat_raiseFlags.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_div.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_add.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_eq.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_isSignalingNaN.c
nvidia-open>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_eq_signaling.c
nvidia-open>  [ nvidia            ]  CC           generated/g_access_cntr_buffer_nvoc.c
nvidia-open> ../common/shared/nvstatus/nvstatus.c:24:10: fatal error: 'nvstatus.h' file not found
nvidia-open>    24 | #include "nvstatus.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> ../common/softfloat/source/8086-SSE/softfloat_raiseFlags.c:37:10: fatal error: 'platform.h' file not found
nvidia-open>    37 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> ../common/softfloat/source/f32_isSignalingNaN.c:38:10: fatal error: 'platform.h' file not found
nvidia-open>    38 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> ../common/softfloat/source/f32_add.c:39:10: fatal error: 'platform.h' file not found
nvidia-open>    39 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/8086-SSE/s_commonNaNToF64UI.c:38:10: fatal error: 'platform.h' file not found
nvidia-open>    38../common/softfloat/source/f32_eq_signaling.c../common/softfloat/source/f32_eq.c | ::#3939i:n:1010c:: l ude fatal error: fatal error: "pl'platform.h' file not founda'platform.h' file not foundt
nvidia-open>
nvidia-open> form.   h39"    | 39
nvidia-open> #       | i| #ni         ^~~~~~~~~~~~cn
nvidia-open> lculdued e" p"lpaltaftofromr.mh."h"
nvidia-open>
nvidia-open> |       |          ^~~~~~~~~~~~
nvidia-open>          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/8086-SSE/s_propagateNaNF32UI.c:39:10: fatal error: 'platform.h' file not found
nvidia-open>    39 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/8086-SSE/s_commonNaNToF16UI.c:make[1]: *** [Makefile:215: _out/Linux_x86_64/softfloat_raiseFlags.o] Error 1
nvidia-open> 38:10: fatal error: 'platform.h' file not found
nvidia-open>    38 | #incmake[1]: *** Waiting for unfinished jobs....
nvidia-open> lude "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/f32_div.c:39:10: fatal error: 'platform.h' file not found
nvidia-open>    39 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/8086-SSE/s_f64UIToCommonNaN.c:38:10: fatal error: 'platform.h' file not found
nvidia-open>    38 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/nvstatus.o] Error 1
nvidia-open> ../common/softfloat/source/8086-SSE/s_commonNaNToF32UI.c:38:10: fatal error: 'platform.h' file not found
nvidia-open>    38 | #include "platform.1h error" generated.
nvidia-open>
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> ../common/softfloat/source/8086-SSE/s_f32UIToCommonNaN.c:38:10: fatal error: 'platform.h' file not found
nvidia-open>    38 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> ../common/softfloat/source/8086-SSE/s_propagateNaNF64UI.c:39:10: fatal error: 'platform.h' file not found
nvidia-open>    39 | #include "platform.h"
nvidia-open>       |          ^~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open>  [ nvidia            ]  CC           generated/g_binary_api_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_all_dcl_pb.c
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/f32_isSignalingNaN.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/f32_div.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/f32_eq.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/f32_add.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_commonNaNToF16UI.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_commonNaNToF64UI.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_f64UIToCommonNaN.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_f32UIToCommonNaN.o] Error 1
nvidia-open>  [ nvidia            ]  CC           generated/g_ccsl_nvoc.c
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_commonNaNToF32UI.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_propagateNaNF32UI.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/f32_eq_signaling.o] Error 1
nvidia-open> make[1]: *** [Makefile:215: _out/Linux_x86_64/s_propagateNaNF64UI.o] Error 1
nvidia-open>  [ nvidia            ]  CC           generated/g_bindata.c
nvidia-open>  [ nvidia            ]  CC           generated/g_ce_utils_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_channel_descendant_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_chips2halspec_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_chipset_nvoc.c
nvidia-open> generated/g_access_cntr_buffer_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open>  [ nvidia            ]  CC           generated/g_client_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_client_resource_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_conf_compute_api_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_compute_instance_subscription_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_conf_compute_nvoc.c
nvidia-open> 1 error generated.
nvidia-open>  [ nvidia            ]  CC           generated/g_console_mem_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_context_dma_nvoc.c
nvidia-open>  [ nvidia            ]  CC           generated/g_crashcat_engine_nvoc.c
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_access_cntr_buffer_nvoc.o] Error 1
nvidia-open> make[1]: *** Waiting for unfinished jobs....
nvidia-open> generated/g_binary_api_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_chips2halspec_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_channel_descendant_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_ce_utils_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvogenerated/g_all_dcl_pb.cc:/3r:u10n:t imefatal error: .h"'nvtypes.h' file not found
nvidia-open>
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open>     3 | #include generated/g_chipset_nvoc.c":n2v:t10y:p es.fatal error: h"'nvoc/runtime.h' file not found
nvidia-open>
nvidia-open> |          ^~~~~~~~~~~
nvidia-open> 2 | #generated/g_bindata.ci:n26c:l10u:d e "fatal error: nvo'core/bin_data.h' file not foundc/
nvidia-open> runtim   e26. | h#"in
nvidia-open>       c| lu         ^~~~~~~~~~~~~~~~d
nvidia-open> e generated/g_ccsl_nvoc.c":c2o:r10e:/ binfatal error: _da'nvoc/runtime.h' file not foundta
nvidia-open> .h"
nvidia-open>       |     2         ^~~~~~~~~~~~~~~~~ |
nvidia-open> #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> generated/g_client_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/rungenerated/g_console_mem_nvoc.ct:i2m:e10.:h "
nvidia-open> fatal error:       |          ^~~~~~~~~~~~~~~~'nvoc/runtime.h' file not found
nvidia-open>
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_conf_compute_api_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_compute_instance_subscription_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_conf_compute_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> generated/g_client_resource_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> 1 error generated.
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_ccsl_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_chips2halspec_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_all_dcl_pb.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: Leaving directory '/build/source/src/nvidia-modeset'
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_chipset_nvoc.o] Error 1
nvidia-open> make: *** [Makefile:46: src/nvidia-modeset/_out/Linux_x86_64/nv-modeset-kernel.o] Error 2
nvidia-open> make: *** Waiting for unfinished jobs....
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_channel_descendant_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_binary_api_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_ce_utils_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> generated/g_context_dma_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_console_mem_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_client_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_conf_compute_api_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_compute_instance_subscription_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_conf_compute_nvoc.o] Error 1
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_client_resource_nvoc.o] Error 1
nvidia-open> generated/g_crashcat_engine_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
nvidia-open>     2 | #include "nvoc/runtime.h"
nvidia-open>       |          ^~~~~~~~~~~~~~~~
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_context_dma_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_crashcat_engine_nvoc.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_bindata.o] Error 1
nvidia-open> make[1]: Leaving directory '/build/source/src/nvidia'
nvidia-open> make: *** [Makefile:34: src/nvidia/_out/Linux_x86_64/nv-kernel.o] Error 2
error: builder for '/nix/store/nlyawfgxkjjm2v0cyq8yz2ksz41axbdj-nvidia-open-6.10.0-560.28.03.drv' failed with exit code 2;
       last 40 log lines:
       >       |          ^~~~~~~~~~~~~~~~
       > generated/g_client_resource_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
       >     2 | #include "nvoc/runtime.h"
       >       |          ^~~~~~~~~~~~~~~~
       > 1 error generated.
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_ccsl_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_chips2halspec_nvoc.o] Error 1
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_all_dcl_pb.o] Error 1
       > 1 error generated.
       > make[1]: Leaving directory '/build/source/src/nvidia-modeset'
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_chipset_nvoc.o] Error 1
       > make: *** [Makefile:46: src/nvidia-modeset/_out/Linux_x86_64/nv-modeset-kernel.o] Error 2
       > make: *** Waiting for unfinished jobs....
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_channel_descendant_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_binary_api_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_ce_utils_nvoc.o] Error 1
       > 1 error generated.
       > generated/g_context_dma_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
       >     2 | #include "nvoc/runtime.h"
       >       |          ^~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_console_mem_nvoc.o] Error 1
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_client_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_conf_compute_api_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_compute_instance_subscription_nvoc.o] Error 1
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_conf_compute_nvoc.o] Error 1
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_client_resource_nvoc.o] Error 1
       > generated/g_crashcat_engine_nvoc.c:2:10: fatal error: 'nvoc/runtime.h' file not found
       >     2 | #include "nvoc/runtime.h"
       >       |          ^~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_context_dma_nvoc.o] Error 1
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_crashcat_engine_nvoc.o] Error 1
       > 1 error generated.
       > make[1]: *** [Makefile:203: _out/Linux_x86_64/g_bindata.o] Error 1
       > make[1]: Leaving directory '/build/source/src/nvidia'
       > make: *** [Makefile:34: src/nvidia/_out/Linux_x86_64/nv-kernel.o] Error 2
       For full logs, run 'nix log /nix/store/nlyawfgxkjjm2v0cyq8yz2ksz41axbdj-nvidia-open-6.10.0-560.28.03.drv'.
```
