From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Sun, 10 Dec 2023 16:30:22 +0000
Message-ID: <273374.rc1421779619@nixpkgs.nixlore.dev>
In-Reply-To: <273374.rc1421776544@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.rc1421776544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1421779619
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -48,8 +51,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    dmidecode
> +    polkit
> +    systemd
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/utils/memory.rs \
> +      --replace '"dmidecode"' '"${dmidecode}/bin/dmidecode"'

https://github.com/nokyan/resources/blob/504398b6de2f37fb127217ce4c9850318f42bb5d/src/utils/cpu.rs#L66 This should also be patched.
