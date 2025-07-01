From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_latest-libre: 19812 -> 19835
Date: Tue, 01 Jul 2025 00:58:12 +0000
Message-ID: <418293.rc2176200794@nixpkgs.nixlore.dev>
In-Reply-To: <418293.rc2159996048@nixpkgs.nixlore.dev>
References: <418293@nixpkgs.nixlore.dev> <418293.rc2159996048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418293#discussion_r2176200794
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
> @@ -30,16 +30,30 @@ linux.override {
> [...]
>        '';
> +
>        installPhase = ''
> +        runHook preInstall
> +
>          cp -r . "$out"
> +
> +        runHook postInstall

Will do.
