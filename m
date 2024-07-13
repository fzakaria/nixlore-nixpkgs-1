From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos - ollama - NVIDIA GeForce RTX 3060 Cuda not working
Date: Sat, 13 Jul 2024 20:45:43 +0000
Message-ID: <326913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326913
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bought [this GPU](https://www.newegg.ca/msi-geforce-rtx-3060-rtx-3060-ventus-2x-12g-oc/p/N82E16814137632?Item=N82E16814137632) specifically because it was listed at the top of the [recommended hardware on ollama](https://github.com/ollama/ollama/blob/main/docs/gpu.md) Tried to enable ollama as well the overall nvidia support, but nothing seems to be picking up the device.

Here is my config: https://github.com/asosnovsky/nixos-setup/blob/main/hosts/hl-bigbox1.nix 

Here is my device info
```
Gigabyte Technology Co., Ltd. B550 GAMING X V2
│
├─AMD Ryzen 5 3600 6-Core Processor:
│ │   Device ID:          4bde70ba4e39b28f9eab1628f9dd6e6244c03027
│ │   Current version:    0x08701030
│ │   Vendor:             Advanced Micro Devices, Inc.
│ │   GUIDs:              b54f3c89-8a41-5b9f-9a5c-0367c19a9451 ← CPUID\PRO_0&FAM_17&MOD_71
│ │                       d951a23c-a920-50ac-ad89-0660aa0be95c ← CPUID\PRO_0&FAM_17&MOD_71&STP_0
│ │   Device Flags:       • Internal device
│ │
├─GA106 [GeForce RTX 3060 Lite Hash Rate]:
│     Device ID:          08740947f5235290dc47990eb8e3468dad7fe6b8
│     Current version:    a1
│     Vendor:             NVIDIA Corporation (PCI:0x10DE, PCI:0x1022)
│     GUIDs:              2954a00b-f08f-56ad-81f7-7e22bedfdfc7 ← PCI\VEN_10DE&DEV_2504
│                         533f2b03-1243-530c-a168-9706751fc035 ← PCI\VEN_10DE&DEV_2504&SUBSYS_1462397D
│                         2d530482-50db-5cbc-97f7-6ae02507276d ← PCI\VEN_1022&DEV_1483
│                         0b05f0c1-7f0b-59e0-adb4-0e58b9b6e7e3 ← PCI\VEN_1022&DEV_1483&SUBSYS_10221453
│     Device Flags:       • Internal device
│                         • Cryptographic hash verification is available
│
├─TPM:
│     Device ID:          c6a80ac3a22083423992a3cb15018989f37834d6
│     Summary:            TPM 2.0 Device
│     Current version:    3.87.0.5
│     Vendor:             Advanced Micro Devices, Inc. (TPM:AMD)
│     GUIDs:              9305de1c-1e12-5665-81c4-37f8e51219b8 ← TPM\VEN_AMD&DEV_0001
│                         78a291ae-b499-5b0f-8f1d-74e1fefd0b1c ← TPM\VEN_AMD&MOD_AMD
│                         65a3fced-b423-563f-8098-bf5c329fc063 ← TPM\VEN_AMD&DEV_0001&VER_2.0
│                         5e704f0d-83cb-5364-8384-f46d725a23b8 ← TPM\VEN_AMD&MOD_AMD&VER_2.0
│     Device Flags:       • Internal device
│                         • System requires external power source
│                         • Needs a reboot after installation
│                         • Device can recover flash failures
│                         • Full disk encryption secrets may be invalidated when updating
│                         • Signed Payload
│
└─WD BLACK SN770 250GB:
      Device ID:          71b677ca0f1bc2c5b804fa1d59e52064ce589293
      Summary:            NVM Express solid state drive
      Current version:    731030WD
      Vendor:             Sandisk Corp (NVME:0x15B7)
      Serial Number:      22196Y802128
      GUIDs:              1524d43d-ed91-5130-8cb6-8b8478508bae ← NVME\VEN_15B7&DEV_5017
                          87cfda90-ce08-52c3-9bb5-0e0718b7e57e ← NVME\VEN_15B7&DEV_5017&SUBSYS_15B75017
                          36698e2e-ae33-573d-a6c0-798393b361ef ← WD_BLACK SN770 250GB
      Device Flags:       • Internal device
                          • Updatable
                          • System requires external power source
                          • Needs a reboot after installation
                          • Device is usable for the duration of the update
```

Here is my nix info

### Steps To Reproduce
```
  services.ollama = {
    enable = true;
    acceleration = "cuda";
    listenAddress = "0.0.0.0:11434";
    environmentVariables = {
      OLLAMA_LLM_LIBRARY = "cuda";
    };
  };
```

### Screenshots
Ollama serve logs from systemctl

```
time=2024-07-13T16:44:09.180-04:00 level=INFO source=routes.go:1054 msg="Listening on 127.0.0.1:11434 (version 0.1.38)"
time=2024-07-13T16:44:09.180-04:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/run/user/1000/ollama2290230408/runners
time=2024-07-13T16:44:13.920-04:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 cuda_v12]"
time=2024-07-13T16:44:13.963-04:00 level=INFO source=types.go:71 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="31.3 GiB" available="5.9 GiB"
```

and while running ollama run llama3:8b

```
root@hl-bigbox1:/home/ari/nixos-setup/ > ollama ps
NAME            ID              SIZE    PROCESSOR       UNTIL
llama3:8b       365c0bd3c000    4.9 GB  100% CPU        4 minutes from now
```

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.05 (Uakari), 24.05.20240624.fc07dc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r5clili0iqprbn4dnngkywsgxm51a5cw-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326913
