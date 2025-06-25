From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Wed, 25 Jun 2025 17:05:57 +0000
Message-ID: <419838.c3005517755@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3005517755
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update really busted my system.  In the previous bug #418212, I had seen some of the "DMCUB error" errors when the integrated GPU in my 9950X3D was enabled alongside my 9070 XT, but things were working on the 9070 XT still.  I was seeing odd issues like UI corruption in calibre (as I reported in #416244) which was apparently due to some operations being performed on one card and then being sent to the other possibly for hardware acceleration purposes.  Disabling the integrated Granite Ridge GPU on the CPU via the BIOS actually fixed that problem and removed the errors I was seeing also.

Now with this update to pull the latest firmware, everything is very unhappy.  With the integrated GPU disabled, my system will boot but without a display as soon as the amdgpu driver is initialized during the initrd phase of boot.  I can log in remotely and attempt restarting my display manager (lightdm) or switch to console, but nothing ever activates the screen.  I do see these same errors right out of the gate in dmesg, although nothing obvious in X.0.log to indicate any other problems:
```
[    2.585144] amdgpu 0000:03:00.0: amdgpu: failed to load ucode DMCUB(0x3D)
[    2.585146] amdgpu 0000:03:00.0: amdgpu: psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x11)
[    2.600515] amdgpu 0000:03:00.0: amdgpu: RAP: optional rap ta ucode is not available
[    2.600515] amdgpu 0000:03:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[    2.600562] amdgpu 0000:03:00.0: amdgpu: smu driver if version = 0x0000002e, smu fw if version = 0x00000032, smu fw program = 0, smu fw version = 0x00684a00 (104.74.0)
[    2.600563] amdgpu 0000:03:00.0: amdgpu: SMU driver if version not matched
[    2.638105] amdgpu 0000:03:00.0: amdgpu: SMU is initialized successfully!
[    2.638592] [drm] Display Core v3.2.325 initialized on DCN 4.0.1
[    2.638593] [drm] DP-HDMI FRL PCON supported
[    2.740676] [drm] Wait for DMUB auto-load failed: 3
[    2.740679] [drm] DMUB hardware initialized: version=0x07002F00
[    2.990828] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.204478] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.425978] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.642859] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.859858] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.077119] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.294439] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.511777] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.729036] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.946318] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.164618] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.381934] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.600119] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.013748] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.230658] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.448457] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.665762] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.891486] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.108895] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.326270] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.543650] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.763701] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.980806] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.197885] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.415010] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.635083] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.852201] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.069331] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.286455] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.506522] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.723649] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.940774] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.157909] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.389810] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.608538] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
```
Now with the integrated GPU enabled again in BIOS, it's more or less the same, but now with even more amdgpu errors trying to initialize both devices presumably:
```
[    1.416082] fbcon: Taking over console
[    1.416377] Console: switching to colour frame buffer device 128x48
[    1.425756] stage-1-init: [Wed Jun 25 16:32:42 UTC 2025] loading module amdgpu...
[    1.440664] ACPI: video: Video Device [VGA] (multi-head: yes  rom: no  post: no)
[    1.440854] input: Video Bus as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/device:20/LNXVIDEO:00/input/input0
[    2.284554] [drm] amdgpu kernel modesetting enabled.
[    2.284572] amdgpu: vga_switcheroo: detected switching method \_SB_.PCI0.GP17.VGA_.ATPX handle
[    2.284684] amdgpu: ATPX version 1, functions 0x00000000
[    2.287889] amdgpu: Virtual CRAT table created for CPU
[    2.287897] amdgpu: Topology: Add CPU node
[    2.287966] amdgpu 0000:03:00.0: enabling device (0006 -> 0007)
[    2.287987] [drm] initializing kernel modesetting (IP DISCOVERY 0x1002:0x7550 0x1458:0x2424 0xC0).
[    2.287992] [drm] register mmio base: 0xF6C00000
[    2.287992] [drm] register mmio size: 524288
[    2.290901] amdgpu 0000:03:00.0: amdgpu: detected ip block number 0 <soc24_common>
[    2.290902] amdgpu 0000:03:00.0: amdgpu: detected ip block number 1 <gmc_v12_0>
[    2.290902] amdgpu 0000:03:00.0: amdgpu: detected ip block number 2 <ih_v7_0>
[    2.290903] amdgpu 0000:03:00.0: amdgpu: detected ip block number 3 <psp>
[    2.290903] amdgpu 0000:03:00.0: amdgpu: detected ip block number 4 <smu>
[    2.290904] amdgpu 0000:03:00.0: amdgpu: detected ip block number 5 <dm>
[    2.290904] amdgpu 0000:03:00.0: amdgpu: detected ip block number 6 <gfx_v12_0>
[    2.290905] amdgpu 0000:03:00.0: amdgpu: detected ip block number 7 <sdma_v7_0>
[    2.290905] amdgpu 0000:03:00.0: amdgpu: detected ip block number 8 <vcn_v5_0_0>
[    2.290906] amdgpu 0000:03:00.0: amdgpu: detected ip block number 9 <jpeg_v5_0_0>
[    2.290906] amdgpu 0000:03:00.0: amdgpu: detected ip block number 10 <mes_v12_0>
[    2.290913] amdgpu 0000:03:00.0: amdgpu: Fetched VBIOS from VFCT
[    2.290914] amdgpu: ATOM BIOS: 113-R907XTGOL-F2
[    2.323465] Console: switching to colour dummy device 80x25
[    2.333541] amdgpu 0000:03:00.0: vgaarb: deactivate vga console
[    2.333542] amdgpu 0000:03:00.0: amdgpu: Trusted Memory Zone (TMZ) feature not supported
[    2.333562] amdgpu 0000:03:00.0: amdgpu: MEM ECC is not presented.
[    2.333562] amdgpu 0000:03:00.0: amdgpu: SRAM ECC is not presented.
[    2.333570] [drm] vm size is 262144 GB, 4 levels, block size is 9-bit, fragment size is 9-bit
[    2.333576] amdgpu 0000:03:00.0: amdgpu: VRAM: 16304M 0x0000008000000000 - 0x00000083FAFFFFFF (16304M used)
[    2.333577] amdgpu 0000:03:00.0: amdgpu: GART: 512M 0x0000000000000000 - 0x000000001FFFFFFF
[    2.333579] [drm] Detected VRAM RAM=16304M, BAR=16384M
[    2.333580] [drm] RAM width 256bits GDDR6
[    2.333650] [drm] amdgpu: 16304M of VRAM memory ready
[    2.333650] [drm] amdgpu: 30943M of GTT memory ready.
[    2.333658] [drm] GART: num cpu pages 131072, num gpu pages 131072
[    2.333698] amdgpu 0000:03:00.0: amdgpu: PCIE GART of 512M enabled (table at 0x00000083DAB00000).
[    2.333964] [drm] Loading DMUB firmware via PSP: version=0x07002F00
[    2.334250] amdgpu 0000:03:00.0: amdgpu: Found VCN firmware Version ENC: 1.9 DEC: 9 VEP: 0 Revision: 2
[    2.387418] tsc: Refined TSC clocksource calibration: 4291.917 MHz
[    2.387422] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x3ddd907869e, max_idle_ns: 440795398455 ns
[    2.387446] clocksource: Switched to clocksource tsc
[    2.533424] amdgpu 0000:03:00.0: amdgpu: failed to load ucode DMCUB(0x3D)
[    2.533426] amdgpu 0000:03:00.0: amdgpu: psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x11)
[    2.548831] amdgpu 0000:03:00.0: amdgpu: RAP: optional rap ta ucode is not available
[    2.548832] amdgpu 0000:03:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[    2.548859] amdgpu 0000:03:00.0: amdgpu: smu driver if version = 0x0000002e, smu fw if version = 0x00000032, smu fw program = 0, smu fw version = 0x00684a00 (104.74.0)
[    2.548860] amdgpu 0000:03:00.0: amdgpu: SMU driver if version not matched
[    2.577136] amdgpu 0000:03:00.0: amdgpu: SMU is initialized successfully!
[    2.577606] [drm] Display Core v3.2.325 initialized on DCN 4.0.1
[    2.577608] [drm] DP-HDMI FRL PCON supported
[    2.679688] [drm] Wait for DMUB auto-load failed: 3
[    2.679693] [drm] DMUB hardware initialized: version=0x07002F00
[    2.923924] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.137173] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.358964] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.575818] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    3.792669] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.009833] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.227000] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.444193] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.661365] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    4.878523] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.097202] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.314427] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.532350] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    5.946824] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.163668] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.381578] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.599116] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    6.824756] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.042028] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.259290] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.476579] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.696884] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    7.914205] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.131548] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.348903] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.569193] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    8.786517] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.003791] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.221074] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.441355] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.658686] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[    9.875994] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.093294] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.324760] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.543439] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   10.543935] amdgpu 0000:03:00.0: amdgpu: program CP_MES_CNTL : 0x4000000
[   10.543938] amdgpu 0000:03:00.0: amdgpu: program CP_MES_CNTL : 0xc000000
[   10.581709] amdgpu: HMM registered 16304MB device memory
[   10.582594] kfd kfd: amdgpu: Allocated 3969056 bytes on gart
[   10.582605] kfd kfd: amdgpu: Total number of KFD nodes to be created: 1
[   10.582635] amdgpu: Virtual CRAT table created for GPU
[   10.582744] amdgpu: Topology: Add dGPU node [0x7550:0x1002]
[   10.582745] kfd kfd: amdgpu: added device 1002:7550
[   10.582752] amdgpu 0000:03:00.0: amdgpu: SE 4, SH per SE 2, CU per SH 8, active_cu_number 64
[   10.582755] amdgpu 0000:03:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[   10.582755] amdgpu 0000:03:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[   10.582756] amdgpu 0000:03:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[   10.582757] amdgpu 0000:03:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 6 on hub 0
[   10.582757] amdgpu 0000:03:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 7 on hub 0
[   10.582758] amdgpu 0000:03:00.0: amdgpu: ring sdma0 uses VM inv eng 8 on hub 0
[   10.582758] amdgpu 0000:03:00.0: amdgpu: ring sdma1 uses VM inv eng 9 on hub 0
[   10.582759] amdgpu 0000:03:00.0: amdgpu: ring vcn_unified_0 uses VM inv eng 0 on hub 8
[   10.582759] amdgpu 0000:03:00.0: amdgpu: ring jpeg_dec uses VM inv eng 1 on hub 8
[   10.584951] [drm] ring gfx_32768.1.1 was added
[   10.585113] [drm] ring compute_32768.2.2 was added
[   10.585284] [drm] ring sdma_32768.3.3 was added
[   10.585317] [drm] ring gfx_32768.1.1 ib test pass
[   10.585359] [drm] ring compute_32768.2.2 ib test pass
[   10.585397] [drm] ring sdma_32768.3.3 ib test pass
[   10.587955] amdgpu 0000:03:00.0: amdgpu: Using BACO for runtime pm
[   10.588149] amdgpu 0000:03:00.0: [drm] Registered 4 planes with drm panic
[   10.588150] [drm] Initialized amdgpu 3.63.0 for 0000:03:00.0 on minor 1
[   10.599041] fbcon: amdgpudrmfb (fb0) is primary device
[   10.599571] [drm] pre_validate_dsc:1627 MST_DSC dsc precompute is not needed
[   10.817358] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   11.035698] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   11.271897] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   11.488721] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   11.705637] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   11.922633] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   12.192004] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   12.419259] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   12.636483] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   12.853714] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   13.070998] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   13.291228] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   13.508410] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   13.725580] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   13.942751] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   14.162900] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   14.380180] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   14.597434] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   14.814615] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   15.034726] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   15.252033] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   15.469388] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   15.686716] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   15.908603] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   16.228888] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   16.456132] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   16.673427] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   16.890728] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   17.108061] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   17.366334] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   17.583248] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   17.800313] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   18.017407] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   18.273499] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   18.490393] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   18.707325] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   18.924310] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   19.180232] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   19.397067] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   19.613958] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   19.830996] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   20.051060] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   20.268523] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   20.485848] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   20.703177] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   20.924979] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   21.292881] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   21.519935] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   21.737102] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   21.954316] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   22.171468] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   22.427400] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   22.644252] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   22.861202] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   23.078354] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   23.334416] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   23.551263] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   23.768113] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   23.985248] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   24.241370] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   24.458537] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   24.675591] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   24.892639] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   25.112417] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   25.329208] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   25.546074] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   25.762952] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   25.984614] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   26.404540] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   26.631247] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   26.848048] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   27.065048] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   27.282120] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   27.501945] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   27.718847] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   27.935683] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   28.152542] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   28.372606] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   28.589666] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   28.806750] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.023802] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.243570] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.460402] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.677229] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.894161] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   29.897932] amdgpu 0000:03:00.0: [drm] enabling link 0 failed: 15
[   29.923904] Console: switching to colour frame buffer device 160x45
[   30.335543] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   30.553936] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   30.855025] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   31.077071] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   31.295401] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   31.521940] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   31.740243] amdgpu 0000:03:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[   33.301137] amdgpu 0000:03:00.0: [drm] fb0: amdgpudrmfb frame buffer device
[   33.310768] amdgpu 0000:17:00.0: enabling device (0006 -> 0007)
[   33.310866] [drm] initializing kernel modesetting (IP DISCOVERY 0x1002:0x13C0 0x1458:0xD000 0xC9).
[   33.310882] [drm] register mmio base: 0xF6300000
[   33.310883] [drm] register mmio size: 524288
[   33.312342] amdgpu 0000:17:00.0: amdgpu: detected ip block number 0 <nv_common>
[   33.312344] amdgpu 0000:17:00.0: amdgpu: detected ip block number 1 <gmc_v10_0>
[   33.312344] amdgpu 0000:17:00.0: amdgpu: detected ip block number 2 <navi10_ih>
[   33.312345] amdgpu 0000:17:00.0: amdgpu: detected ip block number 3 <psp>
[   33.312346] amdgpu 0000:17:00.0: amdgpu: detected ip block number 4 <smu>
[   33.312346] amdgpu 0000:17:00.0: amdgpu: detected ip block number 5 <dm>
[   33.312347] amdgpu 0000:17:00.0: amdgpu: detected ip block number 6 <gfx_v10_0>
[   33.312348] amdgpu 0000:17:00.0: amdgpu: detected ip block number 7 <sdma_v5_2>
[   33.312349] amdgpu 0000:17:00.0: amdgpu: detected ip block number 8 <vcn_v3_0>
[   33.312349] amdgpu 0000:17:00.0: amdgpu: detected ip block number 9 <jpeg_v3_0>
[   33.312359] amdgpu 0000:17:00.0: amdgpu: Fetched VBIOS from VFCT
[   33.312361] amdgpu: ATOM BIOS: 102-RAPHAEL-008
[   33.319184] amdgpu 0000:17:00.0: amdgpu: Trusted Memory Zone (TMZ) feature disabled as experimental (default)
[   33.319214] [drm] vm size is 262144 GB, 4 levels, block size is 9-bit, fragment size is 9-bit
[   33.319220] amdgpu 0000:17:00.0: amdgpu: VRAM: 2048M 0x000000F400000000 - 0x000000F47FFFFFFF (2048M used)
[   33.319221] amdgpu 0000:17:00.0: amdgpu: GART: 1024M 0x0000000000000000 - 0x000000003FFFFFFF
[   33.319226] [drm] Detected VRAM RAM=2048M, BAR=2048M
[   33.319226] [drm] RAM width 128bits DDR5
[   33.319330] [drm] amdgpu: 2048M of VRAM memory ready
[   33.319331] [drm] amdgpu: 30943M of GTT memory ready.
[   33.319344] [drm] GART: num cpu pages 262144, num gpu pages 262144
[   33.319441] [drm] PCIE GART of 1024M enabled (table at 0x000000F47FC00000).
[   33.319667] [drm] Loading DMUB firmware via PSP: version=0x05002800
[   33.319931] [drm] use_doorbell being set to: [true]
[   33.319943] amdgpu 0000:17:00.0: amdgpu: Found VCN firmware Version ENC: 1.33 DEC: 4 VEP: 0 Revision: 6
[   33.341922] amdgpu 0000:17:00.0: amdgpu: reserve 0xa00000 from 0xf47e000000 for PSP TMR
[   33.407616] amdgpu 0000:17:00.0: amdgpu: RAS: optional ras ta ucode is not available
[   33.413122] amdgpu 0000:17:00.0: amdgpu: RAP: optional rap ta ucode is not available
[   33.413123] amdgpu 0000:17:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[   33.414505] amdgpu 0000:17:00.0: amdgpu: SMU is initialized successfully!
[   33.414786] [drm] Display Core v3.2.325 initialized on DCN 3.1.5
[   33.414787] [drm] DP-HDMI FRL PCON supported
[   33.415443] [drm] DMUB hardware initialized: version=0x05002800
[   33.416576] [drm] kiq ring mec 2 pipe 1 q 0
[   33.420026] kfd kfd: amdgpu: Allocated 3969056 bytes on gart
[   33.420039] kfd kfd: amdgpu: Total number of KFD nodes to be created: 1
[   33.420639] amdgpu: Virtual CRAT table created for GPU
[   33.421030] amdgpu: Topology: Add dGPU node [0x13c0:0x1002]
[   33.421032] kfd kfd: amdgpu: added device 1002:13c0
[   33.421040] amdgpu 0000:17:00.0: amdgpu: SE 1, SH per SE 1, CU per SH 2, active_cu_number 2
[   33.421042] amdgpu 0000:17:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[   33.421043] amdgpu 0000:17:00.0: amdgpu: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
[   33.421044] amdgpu 0000:17:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 4 on hub 0
[   33.421044] amdgpu 0000:17:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 5 on hub 0
[   33.421045] amdgpu 0000:17:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
[   33.421045] amdgpu 0000:17:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
[   33.421045] amdgpu 0000:17:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
[   33.421046] amdgpu 0000:17:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
[   33.421046] amdgpu 0000:17:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
[   33.421047] amdgpu 0000:17:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
[   33.421047] amdgpu 0000:17:00.0: amdgpu: ring kiq_0.2.1.0 uses VM inv eng 12 on hub 0
[   33.421048] amdgpu 0000:17:00.0: amdgpu: ring sdma0 uses VM inv eng 13 on hub 0
[   33.421048] amdgpu 0000:17:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 8
[   33.421049] amdgpu 0000:17:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 8
[   33.421049] amdgpu 0000:17:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 8
[   33.421050] amdgpu 0000:17:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 8
[   33.421588] amdgpu 0000:17:00.0: amdgpu: Runtime PM not available
[   33.421846] amdgpu 0000:17:00.0: [drm] Registered 4 planes with drm panic
[   33.421847] [drm] Initialized amdgpu 3.63.0 for 0000:17:00.0 on minor 0
[   33.423820] amdgpu 0000:17:00.0: [drm] Cannot find any crtc or sizes
```
But the final result is the same.  My monitor turns off entirely after boot and remains off regardless of what I do physically on console or remotely by restarting services.  Broken either way though.
