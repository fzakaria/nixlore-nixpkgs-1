From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi firmware fails to load with error -2
Date: Wed, 29 Nov 2023 19:56:45 +0000
Message-ID: <271020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271020
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My wifi no longer works on recent revisions of nixpkgs-unstable.

This seems somewhat similar (but not identical) to #250723

When it works:

```
[    7.497001] iwlwifi 0000:3b:00.0: enabling device (0000 -> 0002)
[    7.509104] iwlwifi 0000:3b:00.0: Detected crf-id 0x3617, cnv-id 0x100530 wfpm id 0x80000000
[    7.509387] iwlwifi 0000:3b:00.0: PCI dev 2723/1654, rev=0x340, rfid=0x10a100
[    7.585715] iwlwifi 0000:3b:00.0: api flags index 2 larger than supported by driver
[    7.585745] iwlwifi 0000:3b:00.0: TLV_FW_FSEQ_VERSION: FSEQ Version: 89.3.35.37
[    7.586148] iwlwifi 0000:3b:00.0: loaded firmware version 77.bd067429.0 cc-a0-77.ucode op_mode iwlmvm
```

When it fails (e.g. 2e1689710d48932ee4029ce1776272590015d85c):

```
[    7.560762] iwlwifi 0000:3b:00.0: enabling device (0000 -> 0002)
[    7.571782] iwlwifi 0000:3b:00.0: Detected crf-id 0x3617, cnv-id 0x100530 wfpm id 0x80000000
[    7.571964] iwlwifi 0000:3b:00.0: PCI dev 2723/1654, rev=0x340, rfid=0x10a100
[    7.572574] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-77.ucode failed with error -2
[    7.572594] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-76.ucode failed with error -2
[    7.572633] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-75.ucode failed with error -2
[    7.572645] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-74.ucode failed with error -2
[    7.572657] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-73.ucode failed with error -2
[    7.572668] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-72.ucode failed with error -2
[    7.572679] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-71.ucode failed with error -2
[    7.572710] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-70.ucode failed with error -2
[    7.572720] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-69.ucode failed with error -2
[    7.572732] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-68.ucode failed with error -2
[    7.572743] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-67.ucode failed with error -2
[    7.572754] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-66.ucode failed with error -2
[    7.572765] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-65.ucode failed with error -2
[    7.572776] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-64.ucode failed with error -2
[    7.572787] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-63.ucode failed with error -2
[    7.572799] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-62.ucode failed with error -2
[    7.572813] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-61.ucode failed with error -2
[    7.572824] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-60.ucode failed with error -2
[    7.572837] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-59.ucode failed with error -2
[    7.572848] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-58.ucode failed with error -2
[    7.572859] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-57.ucode failed with error -2
[    7.572870] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-56.ucode failed with error -2
[    7.572880] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-55.ucode failed with error -2
[    7.572891] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-54.ucode failed with error -2
[    7.572902] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-53.ucode failed with error -2
[    7.572913] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-52.ucode failed with error -2
[    7.572924] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-51.ucode failed with error -2
[    7.572937] iwlwifi 0000:3b:00.0: Direct firmware load for iwlwifi-cc-a0-50.ucode failed with error -2
[    7.572938] iwlwifi 0000:3b:00.0: no suitable firmware found!
[    7.574524] iwlwifi 0000:3b:00.0: minimum version required: iwlwifi-cc-a0-50
[    7.576104] iwlwifi 0000:3b:00.0: maximum version supported: iwlwifi-cc-a0-77
[    7.576106] iwlwifi 0000:3b:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
```

Will try to bisect to narrow down when this started failing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271020
