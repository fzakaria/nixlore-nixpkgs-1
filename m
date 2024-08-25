From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_16: 16.0.4 -> 16.1.4
Date: Sun, 25 Aug 2024 21:38:51 +0000
Message-ID: <336353.rc1730435030@nixpkgs.nixlore.dev>
In-Reply-To: <336353.patch.b4df91900246@nixpkgs.nixlore.dev>
References: <336353@nixpkgs.nixlore.dev> <336353.patch.b4df91900246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336353#discussion_r1730435030
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -136,12 +150,17 @@ buildGoModule rec {
> [...]
> +    (if lib.versionAtLeast version "16" then ./tsh_16.patch else ./tsh.patch)
>    ];
>  
>    # Reduce closure size for client machines
>    outputs = [ "out" "client" ];
>  
> +  prePatch = ''
> +    # TODO: remove after https://github.com/NixOS/nixpkgs/pull/332852 merges

https://github.com/NixOS/nixpkgs/pull/332852 has merged
