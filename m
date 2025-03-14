From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs-helper: remove package
Date: Fri, 14 Mar 2025 22:59:04 +0000
Message-ID: <389968.rc1996400788@nixpkgs.nixlore.dev>
In-Reply-To: <389968@nixpkgs.nixlore.dev>
References: <389968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389968#discussion_r1996400788
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecryptfs-helper/package.nix b/pkgs/by-name/ec/ecryptfs-helper/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preInstall
> +    install -Dm555 "$src" "$out/bin/ecryptfs-helper"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Helper script to create/mount/unemount encrypted directories using eCryptfs without needing root permissions";
> +    license = lib.licenses.gpl2Plus;

I don't know why gpl2Plus was set as the license, maybe we should drop this instead.
