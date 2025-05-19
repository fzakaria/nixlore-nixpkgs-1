From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Mon, 19 May 2025 17:08:22 +0000
Message-ID: <408518.rc2096166048@nixpkgs.nixlore.dev>
In-Reply-To: <408518.rc2094646798@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev> <408518.rc2094646798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518#discussion_r2096166048
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix

To be honest, the difference between `meta` and `passthru` is not clear to me.  However, I have a feeling that `meta.isIbusEngine` is better than `passthru.isIbusEngine` because
- `isIbusEngine` feels like a meta info
- the type of `meta.isIbusEngine` can be checked with `checkMeta` (does `checkPassthru` exist?)
