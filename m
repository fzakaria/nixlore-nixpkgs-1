From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: add .desktop
Date: Tue, 12 Nov 2024 21:31:14 +0000
Message-ID: <355282.rc1838799318@nixpkgs.nixlore.dev>
In-Reply-To: <355282.patch.63c3362dc1ff@nixpkgs.nixlore.dev>
References: <355282@nixpkgs.nixlore.dev> <355282.patch.63c3362dc1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355282#discussion_r1838799318
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
> @@ -16,8 +35,10 @@ stdenv.mkDerivation rec {
>    # Copying config and adding version tag before first use to avoid permission
>    # issues if zap tries to copy config on it's own.
>    installPhase = ''
> -    mkdir -p "$out/bin" "$out/share"
> +    mkdir -p "$out/bin" "$out/share" "$out/share/applications"

Remove `mkdir` and `cp` lines, use `install` instead. See some examples in `nixpkgs` repository.
