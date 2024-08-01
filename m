From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for devicetree entry
Date: Thu, 01 Aug 2024 18:24:08 +0000
Message-ID: <319422.c2263694428@nixpkgs.nixlore.dev>
In-Reply-To: <319422@nixpkgs.nixlore.dev>
References: <319422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319422#issuecomment-2263694428
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So testing this in an actually bootable scenario isn't as straightforward as I thought it might be. Since qemu will create the devicetree blob based on the configured peripherals requested on the command line at runtime, we would have to duplicate all the flags that the test framework passes in order to take advantage of the `dumpdtb` parameter to get a working dtb. Since these flags might change over time as the NixOS VM test framework changes, it would probably be a frustrating problem where tests start to fail for strange reasons where the DTBs don't match up. Instead, I added an assertion with just a dummy dtb file to ensure that the boot entry files are populated correctly, but it is not expected for the entry to be bootable by qemu. In the real-world this isn't an issue as the DTB is available prior to boot (usually built from linux source).
