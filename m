From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 09:38:31 +0000
Message-ID: <292494.rc1508729412@nixpkgs.nixlore.dev>
In-Reply-To: <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1508729412
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  postPatch = ''
> +    # patch perl shebangs in the w3mman replacement;
> +    # this script is used when displaying man pages
> +    # using mancha or cha, given a 'man:' URL
> +    substituteInPlace adapter/protocol/man \

i think if you add perl to nativeBuildInputs patchShebangsAuto should automatically pick it up
