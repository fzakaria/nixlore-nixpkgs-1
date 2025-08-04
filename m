From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yodl: 4.03.03 -> 4.05.00
Date: Mon, 04 Aug 2025 13:46:44 +0000
Message-ID: <414128.rc2251554632@nixpkgs.nixlore.dev>
In-Reply-To: <414128.patch.b87b889cb37b@nixpkgs.nixlore.dev>
References: <414128@nixpkgs.nixlore.dev> <414128.patch.b87b889cb37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414128#discussion_r2251554632
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
> @@ -5,55 +5,87 @@
> [...]
> +    changelog = "https://gitlab.com/fbb-git/yodl/-/blob/${finalAttrs.src.tag}/yodl/changelog";
>      description = "Package that implements a pre-document language and tools to process it";
>      homepage = "https://fbb-git.gitlab.io/yodl/";
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ pSub ];
> -    platforms = platforms.linux;
> +    mainProgram = "yodl";
> +    license = lib.licenses.agpl3Only; # Upstream did not clarify the license used. https://gitlab.com/fbb-git/yodl/-/issues/4

FYI: the license file contains `any later version`, indicating that it is `agpl3Plus`.
