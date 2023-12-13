From: "n-hass" <n-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot broken on Raspberry Pi CM4 when using linux_rpi4 kernel package
Date: Wed, 13 Dec 2023 01:17:54 +0000
Message-ID: <270343.c1853113443@nixpkgs.nixlore.dev>
In-Reply-To: <270343@nixpkgs.nixlore.dev>
References: <270343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270343#issuecomment-1853113443
X-GitHub-Login: n-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see my edits in the bug description.

The root cause is actually loading the `bcm2711-rpi-cm4.dtb`, not the patched kernel… mainline does not load this dtb, linux_rpi4 does, hence the issue is reproduced only with linux_rpi4. Removing the dtb does not fix the issue. loading the dtb in mainline reproduces the issue.

Could I please have some input on this problem?
