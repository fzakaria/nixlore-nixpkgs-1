From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numad: 0.5 -> 0.5-unstable-2023-09-06
Date: Sun, 07 Jul 2024 19:46:17 +0000
Message-ID: <315168.rc1667753178@nixpkgs.nixlore.dev>
In-Reply-To: <315168.rc1667700532@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev> <315168.rc1667700532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168#discussion_r1667753178
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numad/default.nix b/pkgs/os-specific/linux/numad/default.nix
> @@ -1,26 +1,23 @@
> [...]
> -  ];
>    postPatch = ''
>      substituteInPlace Makefile --replace "install -m" "install -Dm"
>    '';
>  
>    makeFlags = [ "prefix=$(out)" ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

Thanks for  the suggestion! I had to put it behind writeShellScript (bash didn't seem to like the brackets), but otherwise it worked well
