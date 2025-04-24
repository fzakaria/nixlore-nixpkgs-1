From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-studio: init at 0.3.1
Date: Thu, 24 Apr 2025 20:15:49 +0000
Message-ID: <400653.rc2059160793@nixpkgs.nixlore.dev>
In-Reply-To: <400653.patch.2ae7fb8d6961@nixpkgs.nixlore.dev>
References: <400653@nixpkgs.nixlore.dev> <400653.patch.2ae7fb8d6961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400653#discussion_r2059160793
X-GitHub-Login: ethancedwards8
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

```suggestion
    changelog = "https://github.com/zmkfirmware/zmk-studio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
otherwise LGTM.
