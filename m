From: "Lukas-Heiligenbrunner" <Lukas-Heiligenbrunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Sun, 10 Dec 2023 16:08:22 +0000
Message-ID: <273374.rc1421776544@nixpkgs.nixlore.dev>
In-Reply-To: <273374.patch.71c0dd30ae96@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.patch.71c0dd30ae96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1421776544
X-GitHub-Login: Lukas-Heiligenbrunner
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

Wouldn't the same thing also be necessary for `pkexec` if its not in path?
(https://github.com/nokyan/resources/blob/main/src/utils/memory.rs#L185)
