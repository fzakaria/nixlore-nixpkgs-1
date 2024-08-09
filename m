From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArmTrustedFirmwareRK3588: Don't include unused HDCP blob
Date: Fri, 09 Aug 2024 06:31:13 +0000
Message-ID: <333326.c2277240371@nixpkgs.nixlore.dev>
In-Reply-To: <333326@nixpkgs.nixlore.dev>
References: <333326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333326#issuecomment-2277240371
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't do this. HDCP on RK3588 is necessary. Not in use right now but will be once the platform is fully upstreamed (thank you Collabora). Here's their tracker: https://gitlab.collabora.com/hardware-enablement/rockchip-3588/linux/-/issues/4

The HDCP.bin in question is only for the RK3399, it isn't for this processor and it is not included or used in producing the BL31, as can be seen by the sha256sum of BL31 not changing after it is removed.  How is it related to the work Collabora is undertaking on the RK3588?

It sounds like they're working on support in the Linux kernel.  While I see an ATF repo there as well, I cannot find anything that suggests the work they are undertaking will use this blob.
