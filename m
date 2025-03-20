From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Thu, 20 Mar 2025 16:24:24 +0000
Message-ID: <367406.rc2006022687@nixpkgs.nixlore.dev>
In-Reply-To: <367406.patch.2ddb856be5f6@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.patch.2ddb856be5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r2006022687
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1116,6 +1116,7 @@ mapAliases {
>    opendylan_bin = throw "opendylan_bin has been removed from nixpkgs as it was broken"; # Added 2024-07-15
>    openelec-dvb-firmware = throw "'openelec-dvb-firmware' has been renamed to/replaced by 'libreelec-dvb-firmware'"; # Converted to throw 2024-10-17
>    openethereum = throw "openethereum development has ceased by upstream. Use alternate clients such as go-ethereum, erigon, or nethermind"; # Added 2024-05-13
> +  openexr_3 = openexr; # Added 2025-03-12

Is there some policy or convention that decides if a versioned package could stay inside `pkgs`?

I would imagine that, in the future, there might be `openexr_4`, and that `openexr_3` would reach the end of its lifecycle. Should we leave `openexr_3` inside `pkgs` and let `openexr = openexr_3`?
