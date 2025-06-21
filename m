From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_latest-libre: 19812 -> 19835
Date: Sat, 21 Jun 2025 10:06:27 +0000
Message-ID: <418293.rc2159996048@nixpkgs.nixlore.dev>
In-Reply-To: <418293.patch.4cb34ef9dfad@nixpkgs.nixlore.dev>
References: <418293@nixpkgs.nixlore.dev> <418293.patch.4cb34ef9dfad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418293#discussion_r2159996048
X-GitHub-Login: alyssais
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

These changes should be in a separate commit from the version update.
