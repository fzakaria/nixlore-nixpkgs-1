From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.0 -> 5.5.6
Date: Sat, 31 Aug 2024 16:27:32 +0000
Message-ID: <338600.c2322955169@nixpkgs.nixlore.dev>
In-Reply-To: <338600@nixpkgs.nixlore.dev>
References: <338600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338600#issuecomment-2322955169
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4ilyrun Tested on Linux, builds fine but crashes `amdgpu` every time for some reason.

```
[  355.439988] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, signaled seq=24944, emitted seq=24946
[  355.440193] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process miru pid 22326 thread miru:cs0 pid 22365
[  355.440374] amdgpu 0000:0a:00.0: amdgpu: GPU reset begin!
[  355.777670] amdgpu 0000:0a:00.0: amdgpu: MODE1 reset
[  355.777676] amdgpu 0000:0a:00.0: amdgpu: GPU mode1 reset
[  355.777746] amdgpu 0000:0a:00.0: amdgpu: GPU smu mode1 reset
[  356.285688] amdgpu 0000:0a:00.0: amdgpu: GPU reset succeeded, trying to resume
[  356.285957] [drm] PCIE GART of 512M enabled (table at 0x0000008000F00000).
[  356.286043] [drm] VRAM is lost due to GPU reset!
[  356.286045] amdgpu 0000:0a:00.0: amdgpu: PSP is resuming...
[  356.365137] amdgpu 0000:0a:00.0: amdgpu: reserve 0xa00000 from 0x83fd000000 for PSP TMR
[  356.507821] amdgpu 0000:0a:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[  356.507825] amdgpu 0000:0a:00.0: amdgpu: SMU is resuming...
[  356.507829] amdgpu 0000:0a:00.0: amdgpu: smu driver if version = 0x00000040, smu fw if version = 0x00000041, smu fw program = 0, version = 0x003a5a00 (58.90.0)
[  356.507832] amdgpu 0000:0a:00.0: amdgpu: SMU driver if version not matched
[  356.507865] amdgpu 0000:0a:00.0: amdgpu: use vbios provided pptable
[  356.586645] amdgpu 0000:0a:00.0: amdgpu: SMU is resumed successfully!
[  356.587919] [drm] DMUB hardware initialized: version=0x02020020
[  356.792591] [drm] kiq ring mec 2 pipe 1 q 0
[  356.798675] [drm] JPEG decode initialized successfully.
[  356.798692] amdgpu 0000:0a:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[  356.798695] amdgpu 0000:0a:00.0: amdgpu: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
[  356.798696] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 4 on hub 0
[  356.798698] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 5 on hub 0
[  356.798699] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
[  356.798700] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
[  356.798701] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
[  356.798703] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
[  356.798704] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
[  356.798705] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
[  356.798707] amdgpu 0000:0a:00.0: amdgpu: ring kiq_0.2.1.0 uses VM inv eng 12 on hub 0
[  356.798708] amdgpu 0000:0a:00.0: amdgpu: ring sdma0 uses VM inv eng 13 on hub 0
[  356.798709] amdgpu 0000:0a:00.0: amdgpu: ring sdma1 uses VM inv eng 14 on hub 0
[  356.798710] amdgpu 0000:0a:00.0: amdgpu: ring sdma2 uses VM inv eng 15 on hub 0
[  356.798712] amdgpu 0000:0a:00.0: amdgpu: ring sdma3 uses VM inv eng 16 on hub 0
[  356.798713] amdgpu 0000:0a:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 8
[  356.798714] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 8
[  356.798715] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 8
[  356.798717] amdgpu 0000:0a:00.0: amdgpu: ring vcn_dec_1 uses VM inv eng 5 on hub 8
[  356.798718] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_1.0 uses VM inv eng 6 on hub 8
[  356.798719] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_1.1 uses VM inv eng 7 on hub 8
[  356.798721] amdgpu 0000:0a:00.0: amdgpu: ring jpeg_dec uses VM inv eng 8 on hub 8
[  356.805690] amdgpu 0000:0a:00.0: amdgpu: recover vram bo from shadow start
[  356.810913] amdgpu 0000:0a:00.0: amdgpu: recover vram bo from shadow done
[  356.810927] amdgpu 0000:0a:00.0: amdgpu: GPU reset(2) succeeded!
```

`uname -a` output:
`Linux BrightFalls 6.10.6 #1-NixOS SMP PREEMPT_DYNAMIC Mon Aug 19 04:05:40 UTC 2024 x86_64 GNU/Linux
`
