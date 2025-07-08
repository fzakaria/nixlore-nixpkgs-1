From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.6 -> 257.7
Date: Tue, 08 Jul 2025 16:48:37 +0000
Message-ID: <423479.c3049644757@nixpkgs.nixlore.dev>
In-Reply-To: <423479@nixpkgs.nixlore.dev>
References: <423479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423479#issuecomment-3049644757
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests are pre-existing failures:

- `installer-systemd-stage-1.bcachefsEncrypted`
- `systemd-journal-gateway`
- `installer-systemd-stage-1.bcachefsSimple`
- `systemd-initrd-vconsole`

These tests, however, are new failures:

- `installer-systemd-stage-1.clevisBcachefsFallback`
- `installer-systemd-stage-1.clevisZfsFallback`
- `installer-systemd-stage-1.clevisZfsParentDatasetFallback`

Although they're all clevis tests, I don't think that's the problem. The error in all of them is `test_driver.errors.MachineError: OCR failed with exit code 1`. So somehow it broke OCR.
