From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Sun, 10 Dec 2023 18:37:16 +0000
Message-ID: <273374.rc1421797271@nixpkgs.nixlore.dev>
In-Reply-To: <273374.rc1421776544@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.rc1421776544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1421797271
X-GitHub-Login: amaxine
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

I've pushed a change adding util-linux for lscpu, and dropping polkit and systemd as:
- makes no sense to pull polkit in if it's not enabled on the system, and the software should fail if it's not present in the specified path (see anything else that calls pkexec in nixpkgs)
- only references to systemd in upstream don't actually make any sense: https://github.com/search?q=repo%3Anokyan%2Fresources%20systemd&type=code
