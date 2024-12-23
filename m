From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] rocmPackages: 6.3.1 -> 6.3.3
Date: Mon, 23 Dec 2024 16:55:25 +0000
Message-ID: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695/commits/b03b26488c8dfc78a2a7417c678d0fadd2935ab6
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocmPackages.hsa-amd-aqlprofile-bin: 6.3.0 -> 6.3.3

rocmPackages.composable_kernel: remove compression step,
offload-compress is builtin now.

remove unused disable-amdgpu-inline.patch

update documentation for build flags

composable_kernel's library files are compressed now so no need to apply our own compression

Various ROCm build fixes required for version bump

Co-authored-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/amdsmi/amd_hsmp.h          | 417 ------------------
 .../rocm-modules/6/amdsmi/default.nix         |  18 +-
 .../rocm-modules/6/aotriton/default.nix       |   2 +-
 .../6/aotriton/triton-remove-distutils.patch  |  68 ---
 .../rocm-modules/6/clr/default.nix            |   8 +-
 .../6/clr/fix-null-stream-sync-perf.patch     | 101 -----
 .../6/composable_kernel/ck4inductor.nix       |   4 +-
 .../6/composable_kernel/default.nix           |  37 +-
 .../disable-amdgpu-inline.patch               |  16 -
 .../6/composable_kernel/unpack.nix            |  29 --
 pkgs/development/rocm-modules/6/default.nix   |   9 +-
 .../rocm-modules/6/half/default.nix           |   2 +-
 .../rocm-modules/6/hip-common/default.nix     |   6 +-
 .../rocm-modules/6/hipblas-common/default.nix |  10 +-
 .../rocm-modules/6/hipblas/default.nix        |   2 +-
 .../rocm-modules/6/hipblaslt/default.nix      |   2 +-
 .../6/hipblaslt/ext-op-first.diff             |  22 -
 .../rocm-modules/6/hipcub/default.nix         |   2 +-
 .../rocm-modules/6/hipfft/default.nix         |   2 +-
 .../rocm-modules/6/hipfort/default.nix        |   4 +-
 .../rocm-modules/6/hipify/default.nix         |   2 +-
 .../rocm-modules/6/hiprand/default.nix        |   2 +-
 .../rocm-modules/6/hipsolver/default.nix      |   2 +-
 .../rocm-modules/6/hipsparse/default.nix      |   2 +-
 .../6/hsa-amd-aqlprofile-bin/default.nix      |  11 +-
 .../clang-at-least-16-LLVMgold-path.patch     |  14 -
 .../rocm-modules/6/llvm/default.nix           |  13 +-
 .../rocm-modules/6/migraphx/default.nix       |  41 +-
 .../rocm-modules/6/miopen/default.nix         |   8 +-
 .../rocm-modules/6/mivisionx/default.nix      |   6 +-
 .../rocm-modules/6/rccl/default.nix           |   4 +-
 .../rocm-modules/6/rdc/default.nix            |   8 +-
 .../rocm-modules/6/rocalution/default.nix     |   2 +-
 .../rocm-modules/6/rocblas/default.nix        |   2 +-
 .../rocm-modules/6/rocdbgapi/default.nix      |   2 +-
 .../rocm-modules/6/rocfft/default.nix         |   2 +-
 .../rocm-modules/6/rocgdb/default.nix         |  28 +-
 .../rocm-modules/6/rocm-cmake/default.nix     |   4 +-
 .../rocm-modules/6/rocm-core/default.nix      |   2 +-
 .../6/rocm-device-libs/default.nix            |   4 +-
 .../rocm-modules/6/rocm-docs-core/default.nix |   6 +-
 .../rocm-modules/6/rocm-runtime/default.nix   |   4 +-
 .../rocm-modules/6/rocm-smi/default.nix       |   2 +-
 .../rocm-modules/6/rocminfo/default.nix       |   4 +-
 .../rocm-modules/6/rocmlir/default.nix        |   3 +-
 .../rocm-modules/6/rocprim/default.nix        |   2 +-
 .../6/rocprofiler-register/default.nix        |   2 +-
 .../rocprofiler/0001-fix-shell-scripts.patch  | 109 -----
 .../0002-include-stdint-in-version.patch      |  12 -
 .../rocm-modules/6/rocprofiler/default.nix    |   4 +-
 .../6/rocr-debug-agent/default.nix            |   2 +-
 .../rocm-modules/6/rocrand/default.nix        |   2 +-
 .../rocm-modules/6/rocsolver/default.nix      |   3 +-
 .../rocm-modules/6/rocsparse/default.nix      |   6 +-
 .../rocm-modules/6/rocthrust/default.nix      |   2 +-
 .../rocm-modules/6/roctracer/default.nix      |   2 +-
 .../rocm-modules/6/rocwmma/default.nix        |   2 +-
 .../rocm-modules/6/rpp/default.nix            |   3 +-
 .../rocm-modules/6/tensile/default.nix        |   2 +-
 59 files changed, 174 insertions(+), 918 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/6/amdsmi/amd_hsmp.h
 delete mode 100644 pkgs/development/rocm-modules/6/aotriton/triton-remove-distutils.patch
 delete mode 100644 pkgs/development/rocm-modules/6/clr/fix-null-stream-sync-perf.patch
 delete mode 100644 pkgs/development/rocm-modules/6/composable_kernel/disable-amdgpu-inline.patch
 delete mode 100644 pkgs/development/rocm-modules/6/composable_kernel/unpack.nix
 delete mode 100644 pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff
 delete mode 100644 pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
 delete mode 100644 pkgs/development/rocm-modules/6/rocprofiler/0001-fix-shell-scripts.patch
 delete mode 100644 pkgs/development/rocm-modules/6/rocprofiler/0002-include-stdint-in-version.patch

diff --git a/pkgs/development/rocm-modules/6/amdsmi/amd_hsmp.h b/pkgs/development/rocm-modules/6/amdsmi/amd_hsmp.h
deleted file mode 100644
index b027cec2ade0..000000000000
--- a/pkgs/development/rocm-modules/6/amdsmi/amd_hsmp.h
+++ /dev/null
@@ -1,417 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-
-#ifndef _UAPI_ASM_X86_AMD_HSMP_H_
-#define _UAPI_ASM_X86_AMD_HSMP_H_
-
-#include <linux/types.h>
-
-#pragma pack(4)
-
-#define HSMP_MAX_MSG_LEN 8
-
-/*
- * HSMP Messages supported
- */
-enum hsmp_message_ids {
-    HSMP_TEST = 1,            /* 01h Increments input value by 1 */
-    HSMP_GET_SMU_VER,         /* 02h SMU FW version */
-    HSMP_GET_PROTO_VER,       /* 03h HSMP interface version */
-    HSMP_GET_SOCKET_POWER,    /* 04h average package power consumption */
-    HSMP_SET_SOCKET_POWER_LIMIT,    /* 05h Set the socket power limit */
-    HSMP_GET_SOCKET_POWER_LIMIT,    /* 06h Get current socket power limit */
-    HSMP_GET_SOCKET_POWER_LIMIT_MAX,/* 07h Get maximum socket power value */
-    HSMP_SET_BOOST_LIMIT,     /* 08h Set a core maximum frequency limit */
-    HSMP_SET_BOOST_LIMIT_SOCKET,    /* 09h Set socket maximum frequency level */
-    HSMP_GET_BOOST_LIMIT,     /* 0Ah Get current frequency limit */
-    HSMP_GET_PROC_HOT,        /* 0Bh Get PROCHOT status */
-    HSMP_SET_XGMI_LINK_WIDTH, /* 0Ch Set max and min width of xGMI Link */
-    HSMP_SET_DF_PSTATE,       /* 0Dh Alter APEnable/Disable messages behavior */
-    HSMP_SET_AUTO_DF_PSTATE,  /* 0Eh Enable DF P-State Performance Boost algorithm */
-    HSMP_GET_FCLK_MCLK,       /* 0Fh Get FCLK and MEMCLK for current socket */
-    HSMP_GET_CCLK_THROTTLE_LIMIT,   /* 10h Get CCLK frequency limit in socket */
-    HSMP_GET_C0_PERCENT,      /* 11h Get average C0 residency in socket */
-    HSMP_SET_NBIO_DPM_LEVEL,  /* 12h Set max/min LCLK DPM Level for a given NBIO */
-    HSMP_GET_NBIO_DPM_LEVEL,  /* 13h Get LCLK DPM level min and max for a given NBIO */
-    HSMP_GET_DDR_BANDWIDTH,   /* 14h Get theoretical maximum and current DDR Bandwidth */
-    HSMP_GET_TEMP_MONITOR,    /* 15h Get socket temperature */
-    HSMP_GET_DIMM_TEMP_RANGE, /* 16h Get per-DIMM temperature range and refresh rate */
-    HSMP_GET_DIMM_POWER,      /* 17h Get per-DIMM power consumption */
-    HSMP_GET_DIMM_THERMAL,    /* 18h Get per-DIMM thermal sensors */
-    HSMP_GET_SOCKET_FREQ_LIMIT,    /* 19h Get current active frequency per socket */
-    HSMP_GET_CCLK_CORE_LIMIT, /* 1Ah Get CCLK frequency limit per core */
-    HSMP_GET_RAILS_SVI,       /* 1Bh Get SVI-based Telemetry for all rails */
-    HSMP_GET_SOCKET_FMAX_FMIN,/* 1Ch Get Fmax and Fmin per socket */
-    HSMP_GET_IOLINK_BANDWITH, /* 1Dh Get current bandwidth on IO Link */
-    HSMP_GET_XGMI_BANDWITH,   /* 1Eh Get current bandwidth on xGMI Link */
-    HSMP_SET_GMI3_WIDTH,      /* 1Fh Set max and min GMI3 Link width */
-    HSMP_SET_PCI_RATE,        /* 20h Control link rate on PCIe devices */
-    HSMP_SET_POWER_MODE,      /* 21h Select power efficiency profile policy */
-    HSMP_SET_PSTATE_MAX_MIN,  /* 22h Set the max and min DF P-State  */
-    HSMP_GET_METRIC_TABLE_VER,/* 23h Get metrics table version */
-    HSMP_GET_METRIC_TABLE,    /* 24h Get metrics table */
-    HSMP_GET_METRIC_TABLE_DRAM_ADDR,/* 25h Get metrics table dram address */
-    HSMP_MSG_ID_MAX,
-};
-
-struct hsmp_message {
-    __u32   msg_id;           /* Message ID */
-    __u16   num_args;         /* Number of input argument words in message */
-    __u16   response_sz;      /* Number of expected output/response words */
-    __u32   args[HSMP_MAX_MSG_LEN]; /* argument/response buffer */
-    __u16   sock_ind;         /* socket number */
-};
-
-enum hsmp_msg_type {
-    HSMP_RSVD = -1,
-    HSMP_SET  = 0,
-    HSMP_GET  = 1,
-};
-
-enum hsmp_proto_versions {
-    HSMP_PROTO_VER2 = 2,
-    HSMP_PROTO_VER3,
-    HSMP_PROTO_VER4,
-    HSMP_PROTO_VER5,
-    HSMP_PROTO_VER6
-};
-
-struct hsmp_msg_desc {
-    int num_args;
-    int response_sz;
-    enum hsmp_msg_type type;
-};
-
-/*
- * User may use these comments as reference, please find the
- * supported list of messages and message definition in the
- * HSMP chapter of respective family/model PPR.
- *
- * Not supported messages would return -ENOMSG.
- */
-static const struct hsmp_msg_desc hsmp_msg_desc_table[]
-                __attribute__((unused)) = {
-    /* RESERVED */
-    {0, 0, HSMP_RSVD},
-
-    /*
-     * HSMP_TEST, num_args = 1, response_sz = 1
-     * input:  args[0] = xx
-     * output: args[0] = xx + 1
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_SMU_VER, num_args = 0, response_sz = 1
-     * output: args[0] = smu fw ver
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_PROTO_VER, num_args = 0, response_sz = 1
-     * output: args[0] = proto version
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_SOCKET_POWER, num_args = 0, response_sz = 1
-     * output: args[0] = socket power in mWatts
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_SET_SOCKET_POWER_LIMIT, num_args = 1, response_sz = 0
-     * input: args[0] = power limit value in mWatts
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_GET_SOCKET_POWER_LIMIT, num_args = 0, response_sz = 1
-     * output: args[0] = socket power limit value in mWatts
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_SOCKET_POWER_LIMIT_MAX, num_args = 0, response_sz = 1
-     * output: args[0] = maximuam socket power limit in mWatts
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_SET_BOOST_LIMIT, num_args = 1, response_sz = 0
-     * input: args[0] = apic id[31:16] + boost limit value in MHz[15:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_SET_BOOST_LIMIT_SOCKET, num_args = 1, response_sz = 0
-     * input: args[0] = boost limit value in MHz
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_GET_BOOST_LIMIT, num_args = 1, response_sz = 1
-     * input: args[0] = apic id
-     * output: args[0] = boost limit value in MHz
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_PROC_HOT, num_args = 0, response_sz = 1
-     * output: args[0] = proc hot status
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_SET_XGMI_LINK_WIDTH, num_args = 1, response_sz = 0
-     * input: args[0] = min link width[15:8] + max link width[7:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_SET_DF_PSTATE, num_args = 1, response_sz = 0
-     * input: args[0] = df pstate[7:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /* HSMP_SET_AUTO_DF_PSTATE, num_args = 0, response_sz = 0 */
-    {0, 0, HSMP_SET},
-
-    /*
-     * HSMP_GET_FCLK_MCLK, num_args = 0, response_sz = 2
-     * output: args[0] = fclk in MHz, args[1] = mclk in MHz
-     */
-    {0, 2, HSMP_GET},
-
-    /*
-     * HSMP_GET_CCLK_THROTTLE_LIMIT, num_args = 0, response_sz = 1
-     * output: args[0] = core clock in MHz
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_C0_PERCENT, num_args = 0, response_sz = 1
-     * output: args[0] = average c0 residency
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_SET_NBIO_DPM_LEVEL, num_args = 1, response_sz = 0
-     * input: args[0] = nbioid[23:16] + max dpm level[15:8] + min dpm level[7:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_GET_NBIO_DPM_LEVEL, num_args = 1, response_sz = 1
-     * input: args[0] = nbioid[23:16]
-     * output: args[0] = max dpm level[15:8] + min dpm level[7:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_DDR_BANDWIDTH, num_args = 0, response_sz = 1
-     * output: args[0] = max bw in Gbps[31:20] + utilised bw in Gbps[19:8] +
-     * bw in percentage[7:0]
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_TEMP_MONITOR, num_args = 0, response_sz = 1
-     * output: args[0] = temperature in degree celsius. [15:8] integer part +
-     * [7:5] fractional part
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_DIMM_TEMP_RANGE, num_args = 1, response_sz = 1
-     * input: args[0] = DIMM address[7:0]
-     * output: args[0] = refresh rate[3] + temperature range[2:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_DIMM_POWER, num_args = 1, response_sz = 1
-     * input: args[0] = DIMM address[7:0]
-     * output: args[0] = DIMM power in mW[31:17] + update rate in ms[16:8] +
-     * DIMM address[7:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_DIMM_THERMAL, num_args = 1, response_sz = 1
-     * input: args[0] = DIMM address[7:0]
-     * output: args[0] = temperature in degree celsius[31:21] + update rate in ms[16:8] +
-     * DIMM address[7:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_SOCKET_FREQ_LIMIT, num_args = 0, response_sz = 1
-     * output: args[0] = frequency in MHz[31:16] + frequency source[15:0]
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_CCLK_CORE_LIMIT, num_args = 1, response_sz = 1
-     * input: args[0] = apic id [31:0]
-     * output: args[0] = frequency in MHz[31:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_RAILS_SVI, num_args = 0, response_sz = 1
-     * output: args[0] = power in mW[31:0]
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_SOCKET_FMAX_FMIN, num_args = 0, response_sz = 1
-     * output: args[0] = fmax in MHz[31:16] + fmin in MHz[15:0]
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_IOLINK_BANDWITH, num_args = 1, response_sz = 1
-     * input: args[0] = link id[15:8] + bw type[2:0]
-     * output: args[0] = io bandwidth in Mbps[31:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_XGMI_BANDWITH, num_args = 1, response_sz = 1
-     * input: args[0] = link id[15:8] + bw type[2:0]
-     * output: args[0] = xgmi bandwidth in Mbps[31:0]
-     */
-    {1, 1, HSMP_GET},
-
-    /*
-     * HSMP_SET_GMI3_WIDTH, num_args = 1, response_sz = 0
-     * input: args[0] = min link width[15:8] + max link width[7:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_SET_PCI_RATE, num_args = 1, response_sz = 1
-     * input: args[0] = link rate control value
-     * output: args[0] = previous link rate control value
-     */
-    {1, 1, HSMP_SET},
-
-    /*
-     * HSMP_SET_POWER_MODE, num_args = 1, response_sz = 0
-     * input: args[0] = power efficiency mode[2:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_SET_PSTATE_MAX_MIN, num_args = 1, response_sz = 0
-     * input: args[0] = min df pstate[15:8] + max df pstate[7:0]
-     */
-    {1, 0, HSMP_SET},
-
-    /*
-     * HSMP_GET_METRIC_TABLE_VER, num_args = 0, response_sz = 1
-     * output: args[0] = metrics table version
-     */
-    {0, 1, HSMP_GET},
-
-    /*
-     * HSMP_GET_METRIC_TABLE, num_args = 0, response_sz = 0
-     */
-    {0, 0, HSMP_GET},
-
-    /*
-     * HSMP_GET_METRIC_TABLE_DRAM_ADDR, num_args = 0, response_sz = 2
-     * output: args[0] = lower 32 bits of the address
-     * output: args[1] = upper 32 bits of the address
-     */
-    {0, 2, HSMP_GET},
-};
-
-/* Metrics table (supported only with proto version 6) */
-struct hsmp_metric_table {
-    __u32 accumulation_counter;
-
-    /* TEMPERATURE */
-    __u32 max_socket_temperature;
-    __u32 max_vr_temperature;
-    __u32 max_hbm_temperature;
-    __u64 max_socket_temperature_acc;
-    __u64 max_vr_temperature_acc;
-    __u64 max_hbm_temperature_acc;
-
-    /* POWER */
-    __u32 socket_power_limit;
-    __u32 max_socket_power_limit;
-    __u32 socket_power;
-
-    /* ENERGY */
-    __u64 timestamp;
-    __u64 socket_energy_acc;
-    __u64 ccd_energy_acc;
-    __u64 xcd_energy_acc;
-    __u64 aid_energy_acc;
-    __u64 hbm_energy_acc;
-
-    /* FREQUENCY */
-    __u32 cclk_frequency_limit;
-    __u32 gfxclk_frequency_limit;
-    __u32 fclk_frequency;
-    __u32 uclk_frequency;
-    __u32 socclk_frequency[4];
-    __u32 vclk_frequency[4];
-    __u32 dclk_frequency[4];
-    __u32 lclk_frequency[4];
-    __u64 gfxclk_frequency_acc[8];
-    __u64 cclk_frequency_acc[96];
-
-    /* FREQUENCY RANGE */
-    __u32 max_cclk_frequency;
-    __u32 min_cclk_frequency;
-    __u32 max_gfxclk_frequency;
-    __u32 min_gfxclk_frequency;
-    __u32 fclk_frequency_table[4];
-    __u32 uclk_frequency_table[4];
-    __u32 socclk_frequency_table[4];
-    __u32 vclk_frequency_table[4];
-    __u32 dclk_frequency_table[4];
-    __u32 lclk_frequency_table[4];
-    __u32 max_lclk_dpm_range;
-    __u32 min_lclk_dpm_range;
-
-    /* XGMI */
-    __u32 xgmi_width;
-    __u32 xgmi_bitrate;
-    __u64 xgmi_read_bandwidth_acc[8];
-    __u64 xgmi_write_bandwidth_acc[8];
-
-    /* ACTIVITY */
-    __u32 socket_c0_residency;
-    __u32 socket_gfx_busy;
-    __u32 dram_bandwidth_utilization;
-    __u64 socket_c0_residency_acc;
-    __u64 socket_gfx_busy_acc;
-    __u64 dram_bandwidth_acc;
-    __u32 max_dram_bandwidth;
-    __u64 dram_bandwidth_utilization_acc;
-    __u64 pcie_bandwidth_acc[4];
-
-    /* THROTTLERS */
-    __u32 prochot_residency_acc;
-    __u32 ppt_residency_acc;
-    __u32 socket_thm_residency_acc;
-    __u32 vr_thm_residency_acc;
-    __u32 hbm_thm_residency_acc;
-    __u32 spare;
-
-    /* New items at the end to maintain driver compatibility */
-    __u32 gfxclk_frequency[8];
-};
-
-/* Reset to default packing */
-#pragma pack()
-
-/* Define unique ioctl command for hsmp msgs using generic _IOWR */
-#define HSMP_BASE_IOCTL_NR    0xF8
-#define HSMP_IOCTL_CMD        _IOWR(HSMP_BASE_IOCTL_NR, 0, struct hsmp_message)
-
-#endif /*_ASM_X86_AMD_HSMP_H_*/
diff --git a/pkgs/development/rocm-modules/6/amdsmi/default.nix b/pkgs/development/rocm-modules/6/amdsmi/default.nix
index 24ea25b3171c..3803928a05da 100644
--- a/pkgs/development/rocm-modules/6/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/6/amdsmi/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   cmake,
   pkg-config,
@@ -20,12 +21,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "6.3.1";
+  version = "6.3.3";
   src = fetchFromGitHub {
     owner = "rocm";
     repo = "amdsmi";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-ZHr7G2/A4t3yH4S5urt1u8DZqGRcXpZUC/eavhkgPMY=";
+    hash = "sha256-hrPqd4ZWqzTG7JRfVwc1SZx6TNS0Q/LFg8yDxrM3mPo=";
   };
 
   postPatch = ''
@@ -33,12 +34,19 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "amd_smi)" ${"'"}''${AMD_SMI_TARGET})' \
       --replace-fail 'target_link_libraries(''${GOAMDSMI_SHIM_TARGET} -L' '#'
 
+    # Manually unpack esmi_ib_src and add amd_hsmp.h so execute-process git clone doesn't run
     cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
     mkdir -p ./esmi_ib_library/include/asm
-    cp ${./amd_hsmp.h} ./esmi_ib_library/include/asm/amd_hsmp.h
+    cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
   '';
 
-  patches = [ ];
+  patches = [
+    # Fix ld.lld undefined reference: drmGetVersion
+    (fetchpatch {
+      url = "https://github.com/ROCm/amdsmi/commit/c3864bf6171970d86dc50fd23f06377736823997.patch";
+      hash = "sha256-zRG1tBD8sIQCWdKfCbXC/Z/6d6NTrRYvRpddPWdM4j8=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -61,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     wrapPythonProgramsIn $out
+    rm $out/bin/amd-smi
+    ln -sf $out/libexec/amdsmi_cli/amdsmi_cli.py $out/bin/amd-smi
   '';
 
   passthru.updateScript = rocmUpdateScript {
diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
index 21c1fc8a70a1..6d6c92293444 100644
--- a/pkgs/development/rocm-modules/6/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/6/aotriton/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (
       owner = "ROCm";
       repo = "aotriton";
       rev = "${finalAttrs.version}";
-      hash = "sha256-15Qr0EgV+pU6Hnmxqy76Nmryqr7qNkoE6iDcg9z35Hk=";
+      hash = "sha256-gSzGYWfyUNLyzqpu3BM8rjFFL7cRVZ+w9L5pnh9QGz4=";
       fetchSubmodules = true;
     };
     env.CXX = compiler;
diff --git a/pkgs/development/rocm-modules/6/aotriton/triton-remove-distutils.patch b/pkgs/development/rocm-modules/6/aotriton/triton-remove-distutils.patch
deleted file mode 100644
index 12ece274d433..000000000000
--- a/pkgs/development/rocm-modules/6/aotriton/triton-remove-distutils.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From https://github.com/triton-lang/triton/pull/1400/files
-diff --git a/python/setup.py b/python/setup.py
-index 1d5eb89c591d..9dfd5a62ad63 100644
---- a/third_party/triton/python/setup.py
-+++ b/third_party/triton/python/setup.py
-@@ -1,14 +1,13 @@
--import distutils
- import os
- import platform
- import re
- import shutil
- import subprocess
- import sys
-+import sysconfig
- import tarfile
- import tempfile
- import urllib.request
--from distutils.version import LooseVersion
- from pathlib import Path
- from typing import NamedTuple
- 
-@@ -154,10 +153,10 @@ def run(self):
-                 "CMake must be installed to build the following extensions: " + ", ".join(e.name for e in self.extensions)
-             )
- 
--        if platform.system() == "Windows":
--            cmake_version = LooseVersion(re.search(r"version\s*([\d.]+)", out.decode()).group(1))
--            if cmake_version < "3.1.0":
--                raise RuntimeError("CMake >= 3.1.0 is required on Windows")
-+        match = re.search(r"version\s*(?P<major>\d+)\.(?P<minor>\d+)([\d.]+)?", out.decode())
-+        cmake_major, cmake_minor = int(match.group("major")), int(match.group("minor"))
-+        if (cmake_major, cmake_minor) < (3, 20):
-+            raise RuntimeError("CMake >= 3.20.0 is required")
- 
-         for ext in self.extensions:
-             self.build_extension(ext)
-@@ -176,7 +175,7 @@ def build_extension(self, ext):
-         if not os.path.exists(self.build_temp):
-             os.makedirs(self.build_temp)
-         # python directories
--        python_include_dir = distutils.sysconfig.get_python_inc()
-+        python_include_dir = sysconfig.get_path("platinclude")
-         cmake_args = [
-             "-DLLVM_ENABLE_WERROR=ON",
-             "-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=" + extdir,
-@@ -200,9 +199,8 @@ def build_extension(self, ext):
-                 cmake_args += ["-A", "x64"]
-             build_args += ["--", "/m"]
-         else:
--            import multiprocessing
-             cmake_args += ["-DCMAKE_BUILD_TYPE=" + cfg]
--            build_args += ['-j' + str(2 * multiprocessing.cpu_count())]
-+            build_args += ['-j' + str(2 * os.cpu_count())]
- 
-         env = os.environ.copy()
-         subprocess.check_call(["cmake", self.base_dir] + cmake_args, cwd=self.build_temp, env=env)
-@@ -245,6 +243,11 @@ def build_extension(self, ext):
-         "Topic :: Software Development :: Build Tools",
-         "License :: OSI Approved :: MIT License",
-         "Programming Language :: Python :: 3.6",
-+        "Programming Language :: Python :: 3.7",
-+        "Programming Language :: Python :: 3.8",
-+        "Programming Language :: Python :: 3.9",
-+        "Programming Language :: Python :: 3.10",
-+        "Programming Language :: Python :: 3.11",
-     ],
-     test_suite="tests",
-     extras_require={
diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index d5d78bd81644..4cafa419ef8c 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -55,7 +55,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs = [
     "out"
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "clr";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-wo3kwk6HQJsP+ycaVh2mmMjEgGlj/Z6KXNXOXbJ1KLs=";
+    hash = "sha256-4qjfnn0kto2sNaSumXxHRHFrf3a3RZILOdhVSxkEs1I=";
   };
 
   nativeBuildInputs = [
@@ -159,8 +159,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # We're not on Windows so these are never installed to hipcc...
     substituteInPlace hipamd/CMakeLists.txt \
-      --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipcc.bat DESTINATION bin)" "" \
-      --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
+      --replace-fail "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipcc.bat DESTINATION bin)" "" \
+      --replace-fail "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
 
     substituteInPlace hipamd/src/hip_embed_pch.sh \
       --replace-fail "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang"
diff --git a/pkgs/development/rocm-modules/6/clr/fix-null-stream-sync-perf.patch b/pkgs/development/rocm-modules/6/clr/fix-null-stream-sync-perf.patch
deleted file mode 100644
index 49c789d17278..000000000000
--- a/pkgs/development/rocm-modules/6/clr/fix-null-stream-sync-perf.patch
+++ /dev/null
@@ -1,101 +0,0 @@
-From 17e7b7c2ef6023be77b22ae83162e78de0a5a936 Mon Sep 17 00:00:00 2001
-From: Anusha GodavarthySurya <anusha.godavarthysurya@amd.com>
-Date: Fri, 11 Oct 2024 17:10:12 +0000
-Subject: [PATCH] SWDEV-472840 SWDEV-461980 - Fix null stream sync performance
-
-=> If null stream is not created during sync skip nullstrm creation
-=> Do cpu wait on blocking & null stream if it exists
-
-Change-Id: I90d6ced6a2dd1782ba58f3fed4e3608fc0efa55a
----
- hipamd/src/hip_device.cpp   | 23 +++++++++++++++++++----
- hipamd/src/hip_internal.hpp |  2 +-
- hipamd/src/hip_stream.cpp   | 22 ++++++++++++++++------
- 3 files changed, 36 insertions(+), 11 deletions(-)
-
-diff --git a/hipamd/src/hip_device.cpp b/hipamd/src/hip_device.cpp
-index 9f6a8e3d0..20889b0fe 100644
---- a/hipamd/src/hip_device.cpp
-+++ b/hipamd/src/hip_device.cpp
-@@ -257,15 +257,30 @@ void Device::destroyAllStreams() {
- }
- 
- // ================================================================================================
--void Device::SyncAllStreams( bool cpu_wait) {
-+void Device::SyncAllStreams(bool cpu_wait, bool wait_blocking_streams_only) {
-   // Make a local copy to avoid stalls for GPU finish with multiple threads
-   std::vector<hip::Stream*> streams;
-   streams.reserve(streamSet.size());
-   {
-     amd::ScopedLock lock(streamSetLock);
--    for (auto it : streamSet) {
--      streams.push_back(it);
--      it->retain();
-+    if (wait_blocking_streams_only) {
-+      auto null_stream = GetNullStream();
-+      for (auto it : streamSet) {
-+        if (it != null_stream && (it->Flags() & hipStreamNonBlocking) == 0) {
-+          streams.push_back(it);
-+          it->retain();
-+        }
-+      }
-+      // Add null stream to the end of the list so that wait happens after all blocking streams.
-+      if (null_stream != nullptr) {
-+        streams.push_back(null_stream);
-+        null_stream->retain();
-+      }
-+    } else {
-+      for (auto it : streamSet) {
-+        streams.push_back(it);
-+        it->retain();
-+      }
-     }
-   }
-   for (auto it : streams) {
-diff --git a/hipamd/src/hip_internal.hpp b/hipamd/src/hip_internal.hpp
-index d0a6dca57..47749c012 100644
---- a/hipamd/src/hip_internal.hpp
-+++ b/hipamd/src/hip_internal.hpp
-@@ -595,7 +595,7 @@ class stream_per_thread {
- 
-     void destroyAllStreams();
- 
--    void SyncAllStreams( bool cpu_wait = true);
-+    void SyncAllStreams( bool cpu_wait = true, bool wait_blocking_streams_only = false);
- 
-     bool StreamCaptureBlocking();
- 
-diff --git a/hipamd/src/hip_stream.cpp b/hipamd/src/hip_stream.cpp
-index 937374977..76a732acd 100644
---- a/hipamd/src/hip_stream.cpp
-+++ b/hipamd/src/hip_stream.cpp
-@@ -357,13 +357,23 @@ hipError_t hipStreamSynchronize_common(hipStream_t stream) {
-       HIP_RETURN(hipErrorStreamCaptureUnsupported);
-     }
-   }
--  bool wait = (stream == nullptr || stream == hipStreamLegacy) ? true : false;
--  auto hip_stream = hip::getStream(stream, wait);
- 
--  // Wait for the current host queue
--  hip_stream->finish();
--  // Release freed memory for all memory pools on the device
--  hip_stream->GetDevice()->ReleaseFreedMemory();
-+  if (stream == nullptr) {
-+    // Do cpu wait on null stream and only on blocking streams
-+    constexpr bool WaitblockingStreamOnly = true;
-+    getCurrentDevice()->SyncAllStreams(true, WaitblockingStreamOnly);
-+
-+    // Release freed memory for all memory pools on the device
-+    getCurrentDevice()->ReleaseFreedMemory();
-+  } else {
-+    constexpr bool wait = false;
-+    auto hip_stream = hip::getStream(stream, wait);
-+
-+    // Wait for the current host queue
-+    hip_stream->finish();
-+    // Release freed memory for all memory pools on the device
-+    hip_stream->GetDevice()->ReleaseFreedMemory();
-+  }
-   return hipSuccess;
- }
- 
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
index cdc27a280856..583c5cbfc5dd 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   python,
-  composable_kernel_build,
+  composable_kernel,
   lib,
   setuptools,
   setuptools-scm,
@@ -15,7 +15,7 @@ buildPythonPackage {
     setuptools-scm
   ];
   version = "6.4.0";
-  inherit (composable_kernel_build) src;
+  inherit (composable_kernel) src;
   pythonImportsCheck = [
     "ck4inductor"
     "ck4inductor.universal_gemm.gen_instances"
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index b9d52fce4999..6c6cecd1b597 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -33,7 +33,8 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "composable_kernel${clr.gpuArchSuffix}";
-  # This version must be PEP 440 compatible because it's the version of the ck4inductor python package too
+  # Picked this version over 6.3 because much easier to get to build
+  # and it matches the version torch 2.6 wants
   version = "6.4.0-unstable-20241220";
 
   outputs =
@@ -47,12 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       "example"
     ];
 
-  patches = [
-    # for Gentoo this gives a significant speedup in build times
-    # not observing speedup. possibly because our LLVM has been patched to fix amdgpu-early-inline-all issues?
-    # ./disable-amdgpu-inline.patch
-  ];
-
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "composable_kernel";
@@ -87,11 +82,14 @@ stdenv.mkDerivation (finalAttrs: {
       "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
       "-DCMAKE_BUILD_TYPE=Release"
       "-DCMAKE_POLICY_DEFAULT_CMP0069=NEW"
+      # "-DDL_KERNELS=ON" # Not needed, slow to build
+      # CK_USE_CODEGEN Required for migraphx which uses device_gemm_multiple_d.hpp
+      # but migraphx requires an incompatible fork of CK and fails anyway
+      # "-DCK_USE_CODEGEN=ON"
+      # It might be worth skipping fp64 in future with this:
+      # "-DDTYPES=fp32;fp16;fp8;bf16;int8"
       # Manually define CMAKE_INSTALL_<DIR>
       # See: https://github.com/NixOS/nixpkgs/pull/197838
-      # "-DDL_KERNELS=ON"
-      # Not turned on because don't think deps require it, slightly speeds up build
-      # "-DCK_USE_CODEGEN=ON"
       "-DCMAKE_INSTALL_BINDIR=bin"
       "-DCMAKE_INSTALL_LIBDIR=lib"
       "-DCMAKE_INSTALL_INCLUDEDIR=include"
@@ -134,16 +132,20 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "add_subdirectory(profiler)" ""
     '';
 
-  # Clamp parallelism based on free memory at build start to avoid OOM
+  # Compile parallelism adjusted based on available RAM
+  # Never uses less than cores/4, never uses more than cores
+  # Link parallelism capped at 2
+  # Set up fancier ninja status line with ETA because this build takes forever
+  # and it's convenient to know around when it'll be done
   preConfigure = ''
     export NINJA_SUMMARIZE_BUILD=1
     export NINJA_STATUS="[%r jobs | %P %f/%t @ %o/s | %w | ETA %W ] "
     MEM_GB_TOTAL=$(awk '/MemTotal/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
     MEM_GB_AVAILABLE=$(awk '/MemAvailable/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
     APPX_GB=$((MEM_GB_AVAILABLE > MEM_GB_TOTAL ? MEM_GB_TOTAL : MEM_GB_AVAILABLE))
-    MAX_CORES=$((1 + APPX_GB / 2))
-    MAX_CORES_LINK=$((1 + APPX_GB / 8))
-    MAX_CORES_LINK=$((MAX_CORES_LINK > NIX_BUILD_CORES ? NIX_BUILD_CORES : MAX_CORES_LINK))
+    MAX_CORES=$((1 + APPX_GB/2))
+    MAX_CORES=$((MAX_CORES < NIX_BUILD_CORES/4 ? NIX_BUILD_CORES/4 : MAX_CORES))
+    LINK_CORES=$((2 > NIX_BUILD_CORES ? NIX_BUILD_CORES : 2))
     export NIX_BUILD_CORES="$((NIX_BUILD_CORES > MAX_CORES ? MAX_CORES : NIX_BUILD_CORES))"
     echo "Picked new core limits NIX_BUILD_CORES=$NIX_BUILD_CORES LINK_CORES=$LINK_CORES based on available mem: $APPX_GB GB"
     cmakeFlagsArray+=(
@@ -153,10 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall =
-    ''
-      zstd --rm $out/lib/libdevice_*_operations.a
-    ''
-    + lib.optionalString buildTests ''
+    lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/test_* $test/bin
     ''
@@ -171,6 +170,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src) repo;
   };
 
+  passthru.anyGfx9Target = lib.lists.any (lib.strings.hasPrefix "gfx9") gpuTargets;
+
   meta = with lib; {
     description = "Performance portable programming model for machine learning tensor operators";
     homepage = "https://github.com/ROCm/composable_kernel";
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/disable-amdgpu-inline.patch b/pkgs/development/rocm-modules/6/composable_kernel/disable-amdgpu-inline.patch
deleted file mode 100644
index 5ccf5239cb1e..000000000000
--- a/pkgs/development/rocm-modules/6/composable_kernel/disable-amdgpu-inline.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Flag -amdgpu-early-inline-all explodes memory consumption, so that build does not fit 64GB of RAM.
-LLVM bug: https://github.com/llvm/llvm-project/issues/86332
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -213,11 +213,6 @@ if(NOT WIN32 AND check-coerce AND ${hip_VERSION_FLAT} GREATER 600241132 AND ${hi
-    message("Adding the amdgpu-coerce-illegal-types=1")
-    add_compile_options("SHELL: -mllvm -amdgpu-coerce-illegal-types=1")
- endif()
--if(NOT WIN32 AND ${hip_VERSION_FLAT} GREATER 600241132)
--   message("Adding -amdgpu-early-inline-all=true and -amdgpu-function-calls=false")
--   add_compile_options("SHELL: -mllvm -amdgpu-early-inline-all=true")
--   add_compile_options("SHELL: -mllvm -amdgpu-function-calls=false")
--endif()
- #
- # Seperate linking jobs from compiling
- # Too many concurrent linking jobs can break the build
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix b/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix
deleted file mode 100644
index c0e40e16965f..000000000000
--- a/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  runCommandLocal,
-  composable_kernel_build,
-  ck4inductor,
-  zstd,
-}:
-let
-  ck = composable_kernel_build;
-in
-runCommandLocal "unpack-${ck.pname}"
-  {
-    nativeBuildInputs = [ zstd ];
-    inherit (ck) meta;
-  }
-  ''
-    mkdir -p $out
-    cp -r --no-preserve=mode ${ck}/* $out
-    for zs in $out/lib/libdevice_*_operations.a.zst; do
-      zstd -dv --rm "$zs" -o "''${zs/.zst}"
-    done
-    substituteInPlace $out/lib/cmake/composable_kernel/*.cmake \
-      --replace "${ck}" "$out"
-    cp -r --no-preserve=mode ${ck4inductor}/* $out/
-
-    if [ ! -e $out/lib/python3.12/site-packages/ck4inductor/library/src/tensor_operation_instance/gpu/gemm_universal ]; then
-      echo "Missing gemm_universal at expected path for pytorch CK backend"
-      exit 1
-    fi
-  ''
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 0a31e5575091..7219a0fdd12a 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -160,9 +160,10 @@ let
 
       rocalution = self.callPackage ./rocalution { };
 
-      rocmlir = self.callPackage ./rocmlir {
+      rocmlir-rock = self.callPackage ./rocmlir {
         buildRockCompiler = true;
       };
+      rocmlir = self.rocmlir-rock;
 
       hipsolver = self.callPackage ./hipsolver { };
 
@@ -174,12 +175,10 @@ let
 
       # hipTensor - Only supports GFX9
 
-      composable_kernel_build = self.callPackage ./composable_kernel { };
+      composable_kernel = self.callPackage ./composable_kernel { };
 
-      # FIXME: we have compressed code objects now, may be able to skip two stages?
-      composable_kernel = self.callPackage ./composable_kernel/unpack.nix { };
       ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
-        inherit (self) composable_kernel_build;
+        inherit (self) composable_kernel;
         inherit (llvm) rocm-merged-llvm;
       };
 
diff --git a/pkgs/development/rocm-modules/6/half/default.nix b/pkgs/development/rocm-modules/6/half/default.nix
index 303f9b957fc8..22b1daa26a1c 100644
--- a/pkgs/development/rocm-modules/6/half/default.nix
+++ b/pkgs/development/rocm-modules/6/half/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/hip-common/default.nix b/pkgs/development/rocm-modules/6/hip-common/default.nix
index b9292936099b..8e42f26c81a0 100644
--- a/pkgs/development/rocm-modules/6/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/6/hip-common/default.nix
@@ -7,15 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIP";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-y85S2fULvbQfwxZukIsMLuQAqWEv1kHL8fdozK4kj5I=";
-    # rev = "5f2d2d109c34e749d7947b48834098eec26a5e67";
-    # hash = "sha256-Lws65mzRJZP/JE9UiHHfX4Y3zOYA6FPxgbAea48D9Gk=";
+    hash = "sha256-eKDbuG57KCg/nZpy+RcDsjyw0pP68qO9K/3ZpSPuMNw=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/development/rocm-modules/6/hipblas-common/default.nix b/pkgs/development/rocm-modules/6/hipblas-common/default.nix
index 8981c89c503a..aa1ef10982d3 100644
--- a/pkgs/development/rocm-modules/6/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblas-common/default.nix
@@ -8,7 +8,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas-common";
-  version = "6.3.1";
+  version = "6.3.3";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "hipBLAS-common";
+    rev = "rocm-${finalAttrs.version}";
+    hash = "sha256-tvNz4ymQ1y3YSUQxAtNu2who79QzSKR+3JEevr+GDWo=";
+  };
+
   nativeBuildInputs = [
     cmake
     rocm-cmake
diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
index 1a486a80de4d..64b7ed1cd8b0 100644
--- a/pkgs/development/rocm-modules/6/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblas/default.nix
@@ -23,7 +23,7 @@
 # Can also use cuBLAS
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
index fe6f22a74cc3..72c2ebca7c31 100644
--- a/pkgs/development/rocm-modules/6/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "hipblaslt${clr.gpuArchSuffix}";
-    version = "6.3.1";
+    version = "6.3.3";
 
     src = fetchFromGitHub {
       owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff b/pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff
deleted file mode 100644
index 87438bf6a5e5..000000000000
--- a/pkgs/development/rocm-modules/6/hipblaslt/ext-op-first.diff
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/library/src/amd_detail/rocblaslt/src/CMakeLists.txt b/library/src/amd_detail/rocblaslt/src/CMakeLists.txt
-index 3d5ace35..8c5a3841 100644
---- a/library/src/amd_detail/rocblaslt/src/CMakeLists.txt
-+++ b/library/src/amd_detail/rocblaslt/src/CMakeLists.txt
-@@ -58,6 +58,8 @@ if( BUILD_WITH_TENSILE )
-     set(Tensile_Options ${Tensile_Options} LAZY_LIBRARY_LOADING)
-   endif()
- 
-+  #TensileCreateExtOpLibraries("${PROJECT_BINARY_DIR}/Tensile/library" "${Tensile_ARCHITECTURE}")
-+
-   # Add a build target for Tensile kernel library
-   # Runtime language is HIP by default
-   # warning our Tensile_ variables may shadow variable in TensileCreateLibraryFiles
-@@ -86,8 +88,6 @@ if( BUILD_WITH_TENSILE )
-     )
-   endif()
- 
--  TensileCreateExtOpLibraries("${PROJECT_BINARY_DIR}/Tensile/library" "${Tensile_ARCHITECTURE}")
--
-   # Create a unique name for TensileHost compiled for rocBLAS
-   set_target_properties( TensileHost PROPERTIES OUTPUT_NAME rocblaslt-tensile CXX_EXTENSIONS NO )
- 
diff --git a/pkgs/development/rocm-modules/6/hipcub/default.nix b/pkgs/development/rocm-modules/6/hipcub/default.nix
index f191cc1d0134..d890e5b12bca 100644
--- a/pkgs/development/rocm-modules/6/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/6/hipcub/default.nix
@@ -17,7 +17,7 @@
 # CUB can also be used as a backend instead of rocPRIM.
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipcub";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hipfft/default.nix b/pkgs/development/rocm-modules/6/hipfft/default.nix
index 76cbf83883cc..0b4b1706d879 100644
--- a/pkgs/development/rocm-modules/6/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/6/hipfft/default.nix
@@ -22,7 +22,7 @@
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfft";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hipfort/default.nix b/pkgs/development/rocm-modules/6/hipfort/default.nix
index 2e0b1769cb51..95b7a48f98a5 100644
--- a/pkgs/development/rocm-modules/6/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/6/hipfort/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfort";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipfort";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-cokHxyb4NDMHeq7RIVz7PBuUKRIHyGdZgDgF6Za4fHM=";
+    hash = "sha256-V5XDNM0bYHKnpkcnaDyxIS1zwsgaByJj+znFxJ6VxR0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/hipify/default.nix b/pkgs/development/rocm-modules/6/hipify/default.nix
index edc05361a50e..738d3f4c2995 100644
--- a/pkgs/development/rocm-modules/6/hipify/default.nix
+++ b/pkgs/development/rocm-modules/6/hipify/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipify";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
index 13446523c5ef..2f6f501f06dc 100644
--- a/pkgs/development/rocm-modules/6/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/6/hiprand/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprand";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hipsolver/default.nix b/pkgs/development/rocm-modules/6/hipsolver/default.nix
index 4f7bc2e46af5..66249fddd5d5 100644
--- a/pkgs/development/rocm-modules/6/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/hipsolver/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuSOLVER
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsolver";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hipsparse/default.nix b/pkgs/development/rocm-modules/6/hipsparse/default.nix
index ec6e467803cf..5fc4240f382b 100644
--- a/pkgs/development/rocm-modules/6/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/hipsparse/default.nix
@@ -20,7 +20,7 @@
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/default.nix b/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/default.nix
index 1dcd91b3fc40..e62f3f515807 100644
--- a/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/default.nix
+++ b/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/default.nix
@@ -9,19 +9,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hsa-amd-aqlprofile-bin";
-  version = "6.3.0";
+  version = "6.3.3";
 
   src =
     let
       inherit (finalAttrs) version;
       patch = rocm-core.ROCM_LIBPATCH_VERSION;
-      majorMinor = lib.versions.major version + "." + lib.versions.minor version;
-      incremental = "39";
+      majorMinor = lib.versions.majorMinor version;
+      poolVersion = if majorMinor + ".0" == version then majorMinor else version;
+      incremental = "74";
       osRelease = "22.04";
     in
     fetchurl {
-      url = "https://repo.radeon.com/rocm/apt/${majorMinor}/pool/main/h/hsa-amd-aqlprofile/hsa-amd-aqlprofile_1.0.0.${patch}-${incremental}~${osRelease}_amd64.deb";
-      hash = "sha256-ghgz5ZgWopgLJcK4Vbwm6zlny3IwxzWz9V0Fuwu35R0=";
+      url = "https://repo.radeon.com/rocm/apt/${poolVersion}/pool/main/h/hsa-amd-aqlprofile/hsa-amd-aqlprofile_1.0.0.${patch}-${incremental}~${osRelease}_amd64.deb";
+      hash = "sha256-Lo6gU9ywkujtsKvnOAwL3L8qQNPwjjm0Pm4OyzoUYao=";
     };
 
   nativeBuildInputs = [ dpkg ];
diff --git a/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch b/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
deleted file mode 100644
index 74cdbacc8a71..000000000000
--- a/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/lib/Driver/ToolChains/CommonArgs.cpp b/lib/Driver/ToolChains/CommonArgs.cpp
-index 34640b3c450d..93c4a4f4ec5c 100644
---- a/lib/Driver/ToolChains/CommonArgs.cpp
-+++ b/lib/Driver/ToolChains/CommonArgs.cpp
-@@ -589,8 +589,7 @@ void tools::addLTOOptions(const ToolChain &ToolChain, const ArgList &Args,
- #endif
- 
-     SmallString<1024> Plugin;
--    llvm::sys::path::native(Twine(D.Dir) +
--                                "/../" CLANG_INSTALL_LIBDIR_BASENAME +
-+    llvm::sys::path::native(Twine("@libllvmLibdir@") +
-                                 PluginName + Suffix,
-                             Plugin);
-     CmdArgs.push_back(Args.MakeArgString(Twine(PluginPrefix) + Plugin));
diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index 366ec2449f9f..dc2b3561936c 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -177,8 +177,9 @@ in
 rec {
   inherit (llvmPackagesRocm) libunwind;
   inherit (llvmPackagesRocm) libcxx;
-  llvm-orig = llvmPackagesRocm.llvm; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig
-  clang-orig = llvmPackagesRocm.clang; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig
+  # Pass through original attrs for debugging where non-overridden llvm/clang is getting used
+  # llvm-orig = llvmPackagesRocm.llvm; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig
+  # clang-orig = llvmPackagesRocm.clang; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.clang-orig
   llvm = (llvmPackagesRocm.llvm.override { ninja = emptyDirectory; }).overrideAttrs (old: {
     dontStrip = profilableStdenv;
     nativeBuildInputs = old.nativeBuildInputs ++ [ removeReferencesTo ];
@@ -305,7 +306,10 @@ rec {
           ];
           pname = "${old.pname}-rocm";
           patches = filteredPatches ++ [
+            # Never add FHS include paths
             ./clang-bodge-ignore-systemwide-incls.diff
+            # Prevents builds timing out if a single compiler invocation is very slow but
+            # per-arch jobs are completing by ensuring there's terminal output
             ./clang-log-jobs.diff
             (fetchpatch {
               # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
@@ -313,9 +317,10 @@ rec {
               url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
               relative = "clang";
             })
-            # FIXME: if llvm was overrideable properly this wouldn't be needed
+            # FIXME: Needed due to https://github.com/NixOS/nixpkgs/issues/375431
+            # Once we can switch to overrideScope this can be removed
             (substituteAll {
-              src = ./clang-at-least-16-LLVMgold-path.patch;
+              src = ./../../../compilers/llvm/common/clang/clang-at-least-16-LLVMgold-path.patch;
               libllvmLibdir = "${llvm.lib}/lib";
             })
           ];
diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
index 3c6b7b68b39a..4560b3866638 100644
--- a/pkgs/development/rocm-modules/6/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/6/migraphx/default.nix
@@ -9,18 +9,19 @@
   clr,
   openmp,
   rocblas,
+  hipblas-common,
+  hipblas,
+  hipblaslt,
   rocmlir,
-  composable_kernel,
   miopen,
   protobuf,
+  abseil-cpp,
   half,
   nlohmann_json,
   msgpack,
   sqlite,
   oneDNN_2,
   blaze,
-  cppcheck,
-  rocm-device-libs,
   texliveSmall,
   doxygen,
   sphinx,
@@ -53,7 +54,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "migraphx";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
@@ -94,8 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openmp
     rocblas
+    hipblas-common
+    hipblas
+    hipblaslt
     rocmlir
-    composable_kernel
     miopen
     protobuf
     half
@@ -104,16 +107,31 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     oneDNN_2
     blaze
-    cppcheck
     python3Packages.pybind11
     python3Packages.onnx
   ];
 
+  LDFLAGS = "-Wl,--allow-shlib-undefined";
+
   cmakeFlags = [
     "-DMIGRAPHX_ENABLE_GPU=ON"
     "-DMIGRAPHX_ENABLE_CPU=ON"
     "-DMIGRAPHX_ENABLE_FPGA=ON"
     "-DMIGRAPHX_ENABLE_MLIR=OFF" # LLVM or rocMLIR mismatch?
+    "-DCMAKE_C_COMPILER=amdclang"
+    "-DCMAKE_CXX_COMPILER=amdclang++"
+    "-DCMAKE_VERBOSE_MAKEFILE=ON"
+    "-DEMBED_USE=CArrays" # Fixes error with lld
+    "-DDMIGRAPHX_ENABLE_PYTHON=ON"
+    "-DROCM_PATH=${clr}"
+    "-DHIP_ROOT_DIR=${clr}"
+    # migraphx relies on an incompatible fork of composable_kernel
+    # migraphxs relies on miopen which relies on current composable_kernel
+    # impossible to build with this ON; we can't link both of them even if we package both
+    "-DMIGRAPHX_USE_COMPOSABLEKERNEL=OFF"
+    "-DOpenMP_C_INCLUDE_DIR=${openmp.dev}/include"
+    "-DOpenMP_CXX_INCLUDE_DIR=${openmp.dev}/include"
+    "-DOpenMP_omp_LIBRARY=${openmp}/lib"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -124,20 +142,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch =
     ''
-      # We need to not use hipcc and define the CXXFLAGS manually due to `undefined hidden symbol: tensorflow:: ...`
-      export CXXFLAGS+="--rocm-path=${clr} --rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode"
+      export CXXFLAGS+=" -w -isystem${rocmlir}/include/rocmlir -I${half}/include -I${abseil-cpp}/include -I${hipblas-common}/include"
       patchShebangs tools
 
       # `error: '__clang_hip_runtime_wrapper.h' file not found [clang-diagnostic-error]`
       substituteInPlace CMakeLists.txt \
         --replace "set(MIGRAPHX_TIDY_ERRORS ALL)" ""
-
-      # JIT library was removed from composable_kernel...
-      # https://github.com/ROCm/composable_kernel/issues/782
-      substituteInPlace src/targets/gpu/CMakeLists.txt \
-        --replace " COMPONENTS jit_library" "" \
-        --replace " composable_kernel::jit_library" "" \
-        --replace "if(WIN32)" "if(TRUE)"
     ''
     + lib.optionalString (!buildDocs) ''
       substituteInPlace CMakeLists.txt \
@@ -180,6 +190,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
-    broken = true;
   };
 })
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 99a1ff9f01af..a0855ba09855 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -54,13 +54,13 @@
 let
   # FIXME: cmake files need patched to include this properly
   cFlags = "-O3 -DNDEBUG -Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include  -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "MIOpen";
     rev = "rocm-${version}";
-    hash = "sha256-KV+tJPD4HQayY8zD4AdOFxxYRnyI47suxX5OgZ7mpdU=";
+    hash = "sha256-rX+BE6wBDMnLyc6eai3bDVvmfahomDO0s10n6HhWu7c=";
     fetchLFS = true;
     fetchSubmodules = true;
     # WORKAROUND: .lfsconfig is incorrectly set to exclude everything upstream
@@ -251,9 +251,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs test src/composable_kernel fin utils install_deps.cmake
 
-    substituteInPlace test/gtest/CMakeLists.txt \
-      --replace "include(googletest)" ""
-
     ln -sf ${gfx900} src/kernels/gfx900.kdb
     ln -sf ${gfx906} src/kernels/gfx906.kdb
     ln -sf ${gfx908} src/kernels/gfx908.kdb
@@ -301,7 +298,6 @@ stdenv.mkDerivation (finalAttrs: {
         )
       } $test/bin/*
     '';
-  # doCheck = false; # FIXME: clang-tidy really slow :(
 
   requiredSystemFeatures = [ "big-parallel" ];
 
diff --git a/pkgs/development/rocm-modules/6/mivisionx/default.nix b/pkgs/development/rocm-modules/6/mivisionx/default.nix
index 22670c5198b7..121d1f9d2262 100644
--- a/pkgs/development/rocm-modules/6/mivisionx/default.nix
+++ b/pkgs/development/rocm-modules/6/mivisionx/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
         "cpu"
     );
 
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
@@ -120,8 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     export CXXFLAGS+=" --rocm-path=${clr} --rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode"
     # Properly find miopen, fix ffmpeg version detection
     substituteInPlace amd_openvx_extensions/CMakeLists.txt \
-      --replace "miopen     PATHS \''${ROCM_PATH} QUIET" "miopen PATHS ${miopen} QUIET" \
-      --replace "\''${ROCM_PATH}/include/miopen/config.h" "${miopen}/include/miopen/config.h"
+      --replace-fail "miopen     PATHS \''${ROCM_PATH} QUIET" "miopen PATHS ${miopen} QUIET" \
+      --replace-fail "\''${ROCM_PATH}/include/miopen/config.h" "${miopen}/include/miopen/config.h"
 
     # Properly find turbojpeg
     substituteInPlace cmake/FindTurboJpeg.cmake \
diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
index dede1e3da4b1..01025f079d7a 100644
--- a/pkgs/development/rocm-modules/6/rccl/default.nix
+++ b/pkgs/development/rocm-modules/6/rccl/default.nix
@@ -34,7 +34,7 @@ in
 # infiniband ib_peer_mem support isn't in the mainline kernel but is carried by some distros
 stdenv.mkDerivation (finalAttrs: {
   pname = "rccl${clr.gpuArchSuffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rccl";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-61yvFqloOO6qtn0H6XsAPvJ6LKlOeXgTD/xbjCuB3zQ=";
+    hash = "sha256-998tDiC0Qp9hhcXtFpiCWqwdKPVT2vNp0GU/rng03Bw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rdc/default.nix b/pkgs/development/rocm-modules/6/rdc/default.nix
index fc28202a11f1..6e9ca6eec56d 100644
--- a/pkgs/development/rocm-modules/6/rdc/default.nix
+++ b/pkgs/development/rocm-modules/6/rdc/default.nix
@@ -8,6 +8,7 @@
   rocm-smi,
   rocm-runtime,
   libcap,
+  libdrm,
   grpc,
   protobuf,
   openssl,
@@ -47,7 +48,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rdc";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-sKsti7LeWsxvOmc9h/srsl0OmHkJIRNRiV+8mFVG3/M=";
+    hash = "sha256-s/31b8/Kn5l1QJ941UMSB8SCzpvODsPfOLMmEBUYYmY=";
   };
 
   nativeBuildInputs =
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       rocm-smi
       rocm-runtime
       libcap
+      libdrm
       grpc
       openssl
     ]
@@ -91,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
       gtest
     ];
 
+  CXXFLAGS = "-I${libcap.dev}/include";
+
   cmakeFlags =
     [
       "-DCMAKE_VERBOSE_MAKEFILE=OFF"
diff --git a/pkgs/development/rocm-modules/6/rocalution/default.nix b/pkgs/development/rocm-modules/6/rocalution/default.nix
index fc50702cabb2..0091d2b5cdf0 100644
--- a/pkgs/development/rocm-modules/6/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/6/rocalution/default.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocalution";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index 9cb3ff03d7f5..c3621933267d 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -61,7 +61,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocblas${clr.gpuArchSuffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
index 6ca3e5b57558..11340dca5676 100644
--- a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
@@ -43,7 +43,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocfft/default.nix b/pkgs/development/rocm-modules/6/rocfft/default.nix
index 53cd7523b52a..4946dfd85fcb 100644
--- a/pkgs/development/rocm-modules/6/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/6/rocfft/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocgdb/default.nix b/pkgs/development/rocm-modules/6/rocgdb/default.nix
index 5e246c6a7feb..0623d4a1a9cb 100644
--- a/pkgs/development/rocm-modules/6/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/6/rocgdb/default.nix
@@ -9,11 +9,13 @@
   flex,
   glibc,
   zlib,
+  zstd,
   gmp,
   mpfr,
   ncurses,
   expat,
   rocdbgapi,
+  perl,
   python3,
   babeltrace,
   sourceHighlight,
@@ -21,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-P9NbYMrCs0UpnaEIP+bJEM6yPiRHzl0lI0J4+A7/ePc=";
+    hash = "sha256-Z+uk+ViLXgk5hXrIhVHRY0Kly7mktYms7M3o9Tmxv8s=";
   };
 
   nativeBuildInputs = [
@@ -35,10 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
     texinfo # For makeinfo
     bison
     flex
+    perl # used in mkinstalldirs script during installPhase
+    python3
   ];
 
   buildInputs = [
     zlib
+    zstd
     gmp
     mpfr
     ncurses
@@ -56,14 +61,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     "--with-iconv-path=${glibc.bin}"
     "--enable-tui"
-    "--with-babeltrace"
+    "--with-babeltrace=${babeltrace}"
     "--with-python=python3"
     "--with-system-zlib"
+    "--with-system-zstd"
     "--enable-64-bit-bfd"
     "--with-gmp=${gmp.dev}"
     "--with-mpfr=${mpfr.dev}"
-    "--with-expat"
-    "--with-libexpat-prefix=${expat.dev}"
+    "--with-expat=${expat}"
 
     # So the installed binary is called "rocgdb" instead on plain "gdb"
     "--program-prefix=roc"
@@ -74,20 +79,27 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-ld"
     "--disable-gas"
     "--disable-gdbserver"
-    "--disable-sim"
     "--disable-gdbtk"
     "--disable-gprofng"
     "--disable-shared"
   ];
 
+  postPatch = ''
+    for file in *; do
+      if [ -f "$file" ]; then
+        patchShebangs "$file"
+      fi
+    done
+  '';
+
   # The source directory for ROCgdb (based on upstream GDB) contains multiple project
   # of GNU’s toolchain (binutils and onther), we only need to install the GDB part.
   installPhase = ''
     make install-gdb
   '';
 
-  # `-Wno-format-nonliteral` doesn't work
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+  env.CFLAGS = "-Wno-switch -Wno-format-nonliteral -I${zstd.dev}/include -I${zlib.dev}/include -I${expat.dev}/include -I${ncurses.dev}/include";
+  env.CXXFLAGS = finalAttrs.env.CFLAGS;
 
   passthru.updateScript = rocmUpdateScript {
     name = finalAttrs.pname;
diff --git a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
index 16969b9cf9e5..cf25cb6ad2ca 100644
--- a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-8kEcwqHJF584AteuddP7Ai7n6ltVZJ8a6RsYIWGMs0U=";
+    hash = "sha256-U4vGkH2iUlNJkqiNmVuFianD4WR9yuGvZsYG58smg0k=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/rocm-modules/6/rocm-core/default.nix b/pkgs/development/rocm-modules/6/rocm-core/default.nix
index e71205db3abb..314324472b67 100644
--- a/pkgs/development/rocm-modules/6/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-core/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
index 81d2ab54e069..492fd2409f6a 100644
--- a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
@@ -20,7 +20,7 @@ let
     else
       throw "Unsupported ROCm LLVM platform";
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "rocm-device-libs";
   # In-tree with ROCm LLVM
   inherit (rocm-merged-llvm) version;
@@ -58,4 +58,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
index 5302f165e5d9..4786935ab77f 100644
--- a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
@@ -10,6 +10,7 @@
   pygithub,
   sphinx,
   breathe,
+  myst-nb,
   myst-parser,
   sphinx-book-theme,
   sphinx-copybutton,
@@ -23,14 +24,14 @@
 # FIXME: Move to rocmPackages_common
 buildPythonPackage rec {
   pname = "rocm-docs-core";
-  version = "1.12.0";
+  version = "1.17.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-docs-core";
     rev = "v${version}";
-    hash = "sha256-++Vi0jZLtHWsGy5IUohgF3P+Q6Jg/d0xWyDA6urbHUA=";
+    hash = "sha256-fGRJyQq0Eook1Dc9Qy+dehQ5BVNX+6pkkFN9adb21Eo=";
   };
 
   buildInputs = [ setuptools ];
@@ -42,6 +43,7 @@ buildPythonPackage rec {
     pygithub
     sphinx
     breathe
+    myst-nb
     myst-parser
     sphinx-book-theme
     sphinx-copybutton
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 1ef12e9a9474..4c67224e1808 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-runtime";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCR-Runtime";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-btpiIPV9REMvrmRSUzBIpBO6ehVIMmEmG+H8hqHDxdE=";
+    hash = "sha256-du20+5VNYgwchGO7W7FIVebBqLPtfSBnmPVbPpgEZjo=";
   };
 
   env.CFLAGS = "-I${numactl.dev}/include -I${elfutils.dev}/include -w";
diff --git a/pkgs/development/rocm-modules/6/rocm-smi/default.nix b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
index c909764bc8e3..d3d9368d6e0d 100644
--- a/pkgs/development/rocm-modules/6/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocminfo/default.nix b/pkgs/development/rocm-modules/6/rocminfo/default.nix
index 79780012a405..796e79f96d75 100644
--- a/pkgs/development/rocm-modules/6/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/6/rocminfo/default.nix
@@ -20,14 +20,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.3.1";
+  version = "6.3.3";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocminfo";
     rev = "rocm-${finalAttrs.version}";
-    sha256 = "sha256-TL57Mznq5qPorDON0EaINBCoEFMN4dcAmRfRgS//nok=";
+    sha256 = "sha256-fQPtO5TNbCbaZZ7VtGkkqng5QZ+FcScdh1opWr5YkLU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index a403dadb882f..9d0983d4cdfd 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   rocmUpdateScript,
   cmake,
   rocm-cmake,
@@ -42,7 +41,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocmlir${suffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocprim/default.nix b/pkgs/development/rocm-modules/6/rocprim/default.nix
index 5b13e5b5e3cc..4ffe51580d9c 100644
--- a/pkgs/development/rocm-modules/6/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprim";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
index 68e0955d4302..66b7c66cb473 100644
--- a/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-register";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocprofiler/0001-fix-shell-scripts.patch b/pkgs/development/rocm-modules/6/rocprofiler/0001-fix-shell-scripts.patch
deleted file mode 100644
index 6dfc8e0d6e55..000000000000
--- a/pkgs/development/rocm-modules/6/rocprofiler/0001-fix-shell-scripts.patch
+++ /dev/null
@@ -1,109 +0,0 @@
-diff --git a/bin/rocprofv2 b/bin/rocprofv2
-index d0445e7..6079af8 100755
---- a/bin/rocprofv2
-+++ b/bin/rocprofv2
-@@ -7,7 +7,8 @@ if [ -n "${ROCP_PRELOAD}" ]; then LD_PRELOAD="${ROCP_PRELOAD}"; fi
- 
- CURRENT_DIR="$( dirname -- "$0"; )";
- ROCPROFV2_DIR=$(dirname -- $(realpath ${BASH_SOURCE[0]}));
--ROCM_DIR=$( dirname -- "$ROCPROFV2_DIR"; )
-+ROCPROFILER_DIR=$( dirname -- "$ROCPROFV2_DIR"; )
-+ROCM_DIR=@rocmtoolkit_merged@
- PLUGIN_LIST=("ctf" "perfetto" "file" "att" "cli")
- RUN_FROM_BUILD=0
- if [[ $ROCPROFV2_DIR == *"/build"* ]]; then
-@@ -15,7 +16,7 @@ if [[ $ROCPROFV2_DIR == *"/build"* ]]; then
-   ROCM_DIR=$ROCPROFV2_DIR
- fi
- 
--export ROCPROFILER_METRICS_PATH=$ROCM_DIR/libexec/rocprofiler/counters/derived_counters.xml
-+export ROCPROFILER_METRICS_PATH=$ROCPROFILER_DIR/libexec/rocprofiler/counters/derived_counters.xml
- export LD_LIBRARY_PATH=$ROCM_DIR/lib:$LD_LIBRARY_PATH
- 
- # Define color code
-@@ -83,7 +84,7 @@ while [ 1 ]; do
-       exit 1
-     fi
-   elif [[ "$1" == "--list-counters" ]]; then
--    export LD_PRELOAD=$LD_PRELOAD:$ROCM_DIR/lib/rocprofiler/librocprofiler_tool.so
-+    export LD_PRELOAD=$LD_PRELOAD:$ROC_DIR/lib/rocprofiler/librocprofiler_tool.so
-     eval $ROCM_DIR/libexec/rocprofiler/ctrl
-     exit 1
-   elif [[ "$1" == "-i" || "$1" == "--input" ]]; then
-@@ -221,7 +222,7 @@ while [ 1 ]; do
-       if [ $RUN_FROM_BUILD == 1 ]; then
-         ATT_PATH=$ROCM_DIR/plugin/att/att/att.py
-       else
--        ATT_PATH=$ROCM_DIR/libexec/rocprofiler/att/att.py
-+        ATT_PATH=$ROCPROFILER_DIR/libexec/rocprofiler/att/att.py
-         export ROCPROFV2_ATT_LIB_PATH=$ROCM_DIR/lib/hsa-amd-aqlprofile/librocprofv2_att.so
-       fi
-       ATT_ARGV=$3
-@@ -294,13 +295,13 @@ if [ -n "$PMC_LINES" ] && [ ! -n "$ATT_ARGV" ]; then
-       export OUTPUT_PATH=$FINAL_PATH
-     fi
-     let COUNTER=COUNTER+1
--    LD_PRELOAD=$LD_PRELOAD:$ROCM_DIR/lib/rocprofiler/librocprofiler_tool.so $*
-+    LD_PRELOAD=$LD_PRELOAD:$ROCPROFILER_DIR/lib/rocprofiler/librocprofiler_tool.so $*
-     if [ -n "$OUTPUT_PATH" ]; then
-       echo -e "\nThe output path for the following counters: $OUTPUT_PATH"
-     fi
-   done
- else
--  LD_PRELOAD=$LD_PRELOAD:$ROCM_DIR/lib/rocprofiler/librocprofiler_tool.so $*
-+  LD_PRELOAD=$LD_PRELOAD:$ROCPROFILER_DIR/lib/rocprofiler/librocprofiler_tool.so $*
- fi
- 
- get_pmc_results_txt_path() {
-diff --git a/bin/rpl_run.sh b/bin/rpl_run.sh
-index 6b236ed..a9c233c 100755
---- a/bin/rpl_run.sh
-+++ b/bin/rpl_run.sh
-@@ -25,16 +25,17 @@
- ROCPROF_ARGS="$*"
- time_stamp=`date +%y%m%d_%H%M%S`
- BIN_DIR=$(dirname $(realpath ${BASH_SOURCE[0]}))
--ROOT_DIR=$(dirname $BIN_DIR)
-+ROCPROFILER_DIR=$(dirname $BIN_DIR)
-+ROOT_DIR=@rocmtoolkit_merged@
- RUN_DIR=`pwd`
- TMP_DIR="/tmp"
- DATA_DIR="rpl_data_${time_stamp}_$$"
- 
--RPL_PATH=$ROOT_DIR/lib
-+RPL_PATH=$ROCPROFILER_DIR/lib
- TLIB_PATH=$RPL_PATH/rocprofiler
- TTLIB_PATH=$ROOT_DIR/lib/roctracer
- ROCM_LIB_PATH=$ROOT_DIR/lib
--PROF_BIN_DIR=$ROOT_DIR/libexec/rocprofiler
-+PROF_BIN_DIR=$ROCPROFILER_DIR/libexec/rocprofiler
- 
- # check if rocprof is supportd on this gpu arch
- V1_SUPPORTED_GPU_ARCHS=("gfx80x","gfx90x","gfx10xx","gfx94x")
-@@ -80,7 +81,7 @@ unset ROCP_PROXY_QUEUE
- # Disable AQL-profile read API
- export AQLPROFILE_READ_API=0
- # ROC Profiler package path
--export ROCP_PACKAGE_DIR=$ROOT_DIR
-+export ROCP_PACKAGE_DIR=$ROCPROFILER_DIR
- # enabled SPM KFD mode
- export ROCP_SPM_KFD_MODE=1
- 
-@@ -400,7 +401,7 @@ unset_v1_envs() {
- 
- ################################################################################################
- # main
--echo "RPL: on '$time_stamp' from '$ROOT_DIR' in '$RUN_DIR'"
-+echo "RPL: on '$time_stamp' from '$ROCPROFILER_DIR' in '$RUN_DIR'"
- # Parsing arguments
- if [ -z "$1" ] ; then
-   usage
-@@ -633,7 +634,7 @@ elif [ "$input_type" = "txt" -o "$input_type" = "none" ] ; then
-   else
-     echo "<metric></metric>" > $RES_DIR/input.xml
-   fi
--  input_list=`/bin/ls $RES_DIR/input*.xml`
-+  input_list=`ls $RES_DIR/input*.xml`
-   export ROCPROFILER_SESS=$RES_DIR
- else
-   fatal "Bad input file type '$INPUT_FILE'"
diff --git a/pkgs/development/rocm-modules/6/rocprofiler/0002-include-stdint-in-version.patch b/pkgs/development/rocm-modules/6/rocprofiler/0002-include-stdint-in-version.patch
deleted file mode 100644
index 4e4aaad463d1..000000000000
--- a/pkgs/development/rocm-modules/6/rocprofiler/0002-include-stdint-in-version.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/tools/versioning/version.cpp b/src/tools/versioning/version.cpp
-index 11bdd00..339743c 100644
---- a/src/tools/versioning/version.cpp
-+++ b/src/tools/versioning/version.cpp
-@@ -1,6 +1,7 @@
- #include <rocm-core/rocm_version.h>
- #include <iostream>
- #include <sstream>
-+#include <stdint.h>
- 
- 
- int main() {
diff --git a/pkgs/development/rocm-modules/6/rocprofiler/default.nix b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
index ed613b726a55..a088276fc852 100644
--- a/pkgs/development/rocm-modules/6/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocprofiler";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-kLiqKwxpeAkziBq4FRWhJ3IAvxVRcxi3AEEWgcVOfw4=";
+    hash = "sha256-x6DVt1logBE8aNnuwukQhsv/vRqkJALcfAF+6yEQuIk=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
index cc1a5f973d9f..972979215a83 100644
--- a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocrand/default.nix b/pkgs/development/rocm-modules/6/rocrand/default.nix
index 02c96b5a8c18..f02a5b736b0d 100644
--- a/pkgs/development/rocm-modules/6/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/6/rocrand/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index c7ddc190d3cc..db0a74f53d94 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsolver${clr.gpuArchSuffix}";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
@@ -120,7 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src) owner repo;
   };
 
-  enableParallelBuilding = true;
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = with lib; {
diff --git a/pkgs/development/rocm-modules/6/rocsparse/default.nix b/pkgs/development/rocm-modules/6/rocsparse/default.nix
index 46498cf24688..7c2976179552 100644
--- a/pkgs/development/rocm-modules/6/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsparse/default.nix
@@ -19,8 +19,8 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocsparse";
-  version = "6.3.1";
+  pname = "rocsparse${clr.gpuArchSuffix}";
+  version = "6.3.3";
 
   outputs =
     [
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocSPARSE";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-vyLfXbnxPZlR6mfbLh1E7S7HdOSHjuhGQcfihAlvvwY=";
+    hash = "sha256-6Cut5rbyqKFzHaXfJZGApyY9Mj1Zq/+U8MkXgy4X4Pw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocthrust/default.nix b/pkgs/development/rocm-modules/6/rocthrust/default.nix
index 05c12afcd437..9381b6111390 100644
--- a/pkgs/development/rocm-modules/6/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/6/rocthrust/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/roctracer/default.nix b/pkgs/development/rocm-modules/6/roctracer/default.nix
index 5ddd3ced37fc..8c68e6e3d29b 100644
--- a/pkgs/development/rocm-modules/6/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/6/roctracer/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rocwmma/default.nix b/pkgs/development/rocm-modules/6/rocwmma/default.nix
index d529bb8d241d..47de6e567424 100644
--- a/pkgs/development/rocm-modules/6/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/6/rocwmma/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocwmma";
-  version = "6.3.1";
+  version = "6.3.3";
 
   outputs =
     [
diff --git a/pkgs/development/rocm-modules/6/rpp/default.nix b/pkgs/development/rocm-modules/6/rpp/default.nix
index cfde91f7d523..2161aef3da05 100644
--- a/pkgs/development/rocm-modules/6/rpp/default.nix
+++ b/pkgs/development/rocm-modules/6/rpp/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
         "cpu"
     );
 
-  version = "6.3.1";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "ROCm";
@@ -99,5 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
+    broken = useOpenCL;
   };
 })
diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index 7e77523d7d08..e8a560813329 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -94,7 +94,7 @@ buildPythonPackage rec {
     clr
   ];
 
-  env.ROCM_PATH = rocminfo;
+  env.ROCM_PATH = "${clr}";
 
   pythonImportsCheck = [ "Tensile" ];
 
