From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clinfo and rocm-smi on nixOS
Date: Sat, 11 Apr 2026 19:34:13 +0000
Message-ID: <356027.c4230052986@nixpkgs.nixlore.dev>
In-Reply-To: <356027@nixpkgs.nixlore.dev>
References: <356027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356027#issuecomment-4230052986
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good now, apologies for the late response here.
I recommend pinging maintainers of the packages you're having trouble with to help ensure your issues are seen.

clinfo will I think only work either with an explicit ICD path like in the sample command below, or with [hardware.amdgpu.opencl.enable](https://search.nixos.org/options?channel=unstable&query=opencl) enabled.

```
$ nix shell nixpkgs#rocmPackages.{rocm-smi,amdsmi,rocminfo} nixpkgs#clinfo -c bash -c 'OCL_ICD_VENDORS=$(nix build --print-out-paths --no-link github:nixos/nixpkgs/nixos-unstable#rocmPackages.clr.icd)/etc/OpenCL/vendors clinfo | head -20; rocminfo | head -20; rocm-smi; amd-smi'
Number of platforms                               1
  Platform Name                                   AMD Accelerated Parallel Processing
  Platform Vendor                                 Advanced Micro Devices, Inc.
  Platform Version                                OpenCL 2.1 AMD-APP (3581.0)
  Platform Profile                                FULL_PROFILE
  Platform Extensions                             cl_khr_icd cl_amd_event_callback 
  Platform Extensions function suffix             AMD
  Platform Host timer resolution                  1ns

  Platform Name                                   AMD Accelerated Parallel Processing
Number of devices                                 1
  Device Name                                     gfx90a:sramecc+:xnack-
  Device Vendor                                   Advanced Micro Devices, Inc.
  Device Vendor ID                                0x1002
  Device Version                                  OpenCL 2.0 
  Driver Version                                  3581.0 (HSA1.1,LC)
  Device OpenCL C Version                         OpenCL C 2.0 
  Device Type                                     GPU
  Device Board Name (AMD)                         AMD Instinct MI210
  Device PCI-e ID (AMD)                           0x740f
ROCk module is loaded
=====================    
HSA System Attributes    
=====================    
Runtime Version:         1.1
Runtime Ext Version:     1.15
System Timestamp Freq.:  1000.000000MHz
Sig. Max Wait Duration:  18446744073709551615 (0xFFFFFFFFFFFFFFFF) (timestamp count)
Machine Model:           LARGE                              
System Endianness:       LITTLE                             
Mwaitx:                  DISABLED
XNACK enabled:           NO
DMAbuf Support:          YES
VMM Support:             YES

==========               
HSA Agents               
==========               
*******                  
Agent 1                  


WARNING: AMD GPU device(s) is/are in a low-power state. Check power control/runtime_status

========================================= ROCm System Management Interface =========================================
=================================================== Concise Info ===================================================
Device  Node  IDs              Temp    Power  Partitions          SCLK    MCLK     Fan  Perf  PwrCap  VRAM%  GPU%  
              (DID,     GUID)  (Edge)  (Avg)  (Mem, Compute, ID)                                                   
====================================================================================================================
0       4     0x740f,   18819  56.0°C  47.0W  N/A, N/A, 0         800Mhz  1600Mhz  0%   auto  300.0W  0%     0%    
====================================================================================================================
=============================================== End of ROCm SMI Log ================================================
+------------------------------------------------------------------------------+
| AMD-SMI 26.2.1+unknown       amdgpu version: Linuxver ROCm version: N/A      |
| VBIOS version: 614907                                                        |
| Platform: Linux Baremetal                                                    |
|-------------------------------------+----------------------------------------|
| BDF                        GPU-Name | Mem-Uti   Temp   UEC       Power-Usage |
| GPU  HIP-ID  OAM-ID  Partition-Mode | GFX-Uti    Fan               Mem-Usage |
|=====================================+========================================|
| 0000:8b:00.0     AMD Instinct MI210 | 0 %      58 °C   0            47/300 W |
|   0       0     N/A             N/A | 0 %        N/A             12/65520 MB |
+-------------------------------------+----------------------------------------+
+------------------------------------------------------------------------------+
| Processes:                                                                   |
|  GPU        PID  Process Name          GTT_MEM  VRAM_MEM  MEM_USAGE     CU % |
|==============================================================================|
|  No running processes found                                                  |
+------------------------------------------------------------------------------+

```
