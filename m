From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nezha-agent: 0.18.5 -> 0.20.2
Date: Sun, 20 Oct 2024 13:24:56 +0000
Message-ID: <347544.rc1807821317@nixpkgs.nixlore.dev>
In-Reply-To: <347544.patch.c778861ff8fd@nixpkgs.nixlore.dev>
References: <347544@nixpkgs.nixlore.dev> <347544.patch.c778861ff8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347544#discussion_r1807821317
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
> @@ -1,45 +1,67 @@
> [...]
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  postInstall = ''
> +    pushd $out/bin
> +    cp agent nezha-agent
> +    rm agent

Why not `mv agent nezha-agent`?
