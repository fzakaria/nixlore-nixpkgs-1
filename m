From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: init at 1.29.0
Date: Tue, 26 Dec 2023 16:00:16 +0000
Message-ID: <276067.rc1436518704@nixpkgs.nixlore.dev>
In-Reply-To: <276067.patch.d31efc291a7d@nixpkgs.nixlore.dev>
References: <276067@nixpkgs.nixlore.dev> <276067.patch.d31efc291a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276067#discussion_r1436518704
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33015,6 +33015,8 @@ with pkgs;
>    }) k3s_1_26 k3s_1_27 k3s_1_28;
>    k3s = k3s_1_27;
>  
> +  k3s_1_29 = callPackage ../applications/networking/cluster/k3s { };

It seems referencing it like this will build all packages in the file, running a build/test today on a fixed line to make sure it behaves like expected. (asking it to build k3s_1_29 builds _26, _27, and _28 as well)
