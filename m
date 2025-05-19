From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Mon, 19 May 2025 18:37:12 +0000
Message-ID: <408518.rc2096291688@nixpkgs.nixlore.dev>
In-Reply-To: <408518.rc2094646798@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev> <408518.rc2094646798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518#discussion_r2096291688
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix

> To sum up, I think it is good to add some check, regardless of whether it is in the form of meta.isIbusEngine or not.

the check could be done at build time (instead of eval time): if the derivation output does not have the right subfolder under `$out/share` then build fails.
