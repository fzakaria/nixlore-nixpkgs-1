From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE PIM fixes, attempt #again
Date: Fri, 08 Mar 2024 14:29:51 +0000
Message-ID: <294256.rc1517788985@nixpkgs.nixlore.dev>
In-Reply-To: <294256.rc1517782086@nixpkgs.nixlore.dev>
References: <294256@nixpkgs.nixlore.dev> <294256.rc1517782086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294256#discussion_r1517788985
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
> @@ -22,4 +22,10 @@ mkKdeDerivation {
>  
>    extraNativeBuildInputs = [qttools shared-mime-info];
>    extraBuildInputs = [kaccounts-integration accounts-qt xz mariadb];
> +
> +  # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +    echo "${mariadb}" > $out/nix-support/depends

Out, it wants the binaries
