From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Thu, 17 Jul 2025 21:10:41 +0000
Message-ID: <424680.rc2214319532@nixpkgs.nixlore.dev>
In-Reply-To: <424680.patch.77ace9e82829@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev> <424680.patch.77ace9e82829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#discussion_r2214319532
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -24,25 +25,46 @@ let
> [...]
> +    hash = "sha256-oNWjYSz0lUuhcP/luSM/3u5+nB+g+0YLLyBanoMSmhQ=";
>    };
>  
>    postPatch = ''
> -    # exclude UI tests
> +    # Strip out the foojay toolchains plugin and the toolchainmanagement
> +    sed -i '/^plugins {/,/^}/d' settings.gradle
> +    sed -i '/^toolchainManagement {/,/^}/d' settings.gradle

Why are we doing this? Can we add that as a comment too?
