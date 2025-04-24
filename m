From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-studio: init at 0.3.1
Date: Thu, 24 Apr 2025 20:33:19 +0000
Message-ID: <400653.rc2059186538@nixpkgs.nixlore.dev>
In-Reply-To: <400653.rc2059160793@nixpkgs.nixlore.dev>
References: <400653@nixpkgs.nixlore.dev> <400653.rc2059160793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400653#discussion_r2059186538
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-studio/package.nix b/pkgs/by-name/zm/zmk-studio/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    makeWrapper "$out/Application/ZMK Studio.app/Contents/MacOS/zmk-studio" "$out/bin/zmk-studio"
> +  '';
> +
> +  meta = {
> +    description = "Tool for runtime keymap updates on ZMK-powered devices without reflashing firmware";
> +    homepage = "https://github.com/zmkfirmware/zmk-studio";
> +    changelog = "https://github.com/zmkfirmware/zmk-studio/blob/${finalAttrs.src.rev}/CHANGELOG.md";

I believe `rev` is the correct one here, because it has the `refs/tags/` prefix, which is a more exact git revision specifier.
