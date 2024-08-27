From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.3 -> 1.3.0
Date: Tue, 27 Aug 2024 02:49:16 +0000
Message-ID: <337324.rc1732048549@nixpkgs.nixlore.dev>
In-Reply-To: <337324.rc1730589766@nixpkgs.nixlore.dev>
References: <337324@nixpkgs.nixlore.dev> <337324.rc1730589766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337324#discussion_r1732048549
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -33,50 +33,61 @@
> [...]
> -  '';
> +  patches = [
> +    # Currently, cargo.lock is broken, so we need to update it using a patch
> +    (fetchpatch {
> +      url = "https://github.com/rustdesk/rustdesk/pull/9171/commits/6a2bc35e542cdde5944501e1ef88b4005e7b3991.patch";
> +      hash = "sha256-/MGHuk7icB8frSbyKsZsjBYXp+IyngdHR5pZu3SGSO8=";
> +    })
> +  ];

This is probably caused by the Cargo.lock having two entires for `core-foundation-sys` as shown [here](https://github.com/NixOS/nixpkgs/blob/271ffd08a7c5cf41e9d367bbbf9e549fd166868c/pkgs/by-name/ru/rustdesk/Cargo.lock#L1234-L1246). See https://github.com/NixOS/nixpkgs/issues/183344
